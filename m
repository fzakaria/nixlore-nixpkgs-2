From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: init at 0.0.10
Date: Tue, 14 Sep 2021 20:36:27 +0000
Message-ID: <136326.c919494238@nixpkgs.nixlore.dev>
In-Reply-To: <136326@nixpkgs.nixlore.dev>
References: <136326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136326#issuecomment-919494238
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin build is failing, maybe you need `darwin.apple_sdk.frameworks.Carbon` in `buildInputs`
