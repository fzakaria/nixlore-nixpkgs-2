From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Tue, 27 Jun 2023 09:59:51 +0000
Message-ID: <226734.c1609183930@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1609183930
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there one or two patches we can fetch to fix this? We don't want to vendor.

It appears that there is a major update coming down the pike which will lift some of the currently outdated dependencies to a current version: https://github.com/microsoft/onnxruntime/pull/15470/files That PR is unfortunately a little out of sync with the `main` branch. It appears that Eigen, as stated by @snnn here too, has already been updated to 3.4 in `main`: https://github.com/microsoft/onnxruntime/blob/main/cmake/deps.txt#L44
