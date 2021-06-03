From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: 2.0.3 -> 2.2.1
Date: Thu, 03 Jun 2021 16:27:57 +0000
Message-ID: <125365.c854006435@nixpkgs.nixlore.dev>
In-Reply-To: <125365@nixpkgs.nixlore.dev>
References: <125365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125365#issuecomment-854006435
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes @NANASHI0X74, unfortunately we need to migrate the dart derivation to something similar to how flutter derivation works ATM, using an `mkFlutter` where you can easily build flutter specifying a version. So for now, you need to bump the dart derivation as well
