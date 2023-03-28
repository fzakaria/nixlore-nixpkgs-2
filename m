From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/opengl: Use the default Mesa package by default.
Date: Tue, 28 Mar 2023 09:29:26 +0000
Message-ID: <223530.c1486519421@nixpkgs.nixlore.dev>
In-Reply-To: <223530@nixpkgs.nixlore.dev>
References: <223530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223530#issuecomment-1486519421
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mismatch between the Mesa version packages are built with and the Mesa version used at runtime should not be an issue. We can revert the version bump for now, but we need to investigate what's actually causing it.
