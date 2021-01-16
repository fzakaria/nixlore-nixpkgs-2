From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Sat, 16 Jan 2021 18:34:16 +0000
Message-ID: <93784.c761612595@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-761612595
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not certain I follow all of this, but I think it would be ideal to avoid breaking the keychain behavior on macOS. I agree with https://github.com/NixOS/nixpkgs/pull/19459#issuecomment-253798766 that this is the behavior macOS users will be expecting. 

If it started requiring manual intervention, I think it'll just be one more of those ongoing support-burden questions.
