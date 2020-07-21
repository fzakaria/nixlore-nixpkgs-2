From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV: 30.0 -> 31.0
Date: Tue, 21 Jul 2020 05:59:15 +0000
Message-ID: <93486.c661651668@nixpkgs.nixlore.dev>
In-Reply-To: <93486@nixpkgs.nixlore.dev>
References: <93486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93486#issuecomment-661651668
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LouisDK1 I have tried again and it still doesnt build. I put `libXNVCtrl` back as dependency as it is required, but then the `disable-os-detection.patch` fails to apply.. I think that patch needs to be adjusted to the new code.
