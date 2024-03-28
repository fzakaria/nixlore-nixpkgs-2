From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password-gui doesn't support PAM
Date: Thu, 28 Mar 2024 17:52:36 +0000
Message-ID: <240810.c2025795003@nixpkgs.nixlore.dev>
In-Reply-To: <240810@nixpkgs.nixlore.dev>
References: <240810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240810#issuecomment-2025795003
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given what was discussed in this issue, is 1Password system authentication expected to work when `programs._1password-gui.enable = true` and `programs._1password-gui.polkitPolicyOwners = [ "myUser" ]` are set appropriately? I'm trying to troubleshoot why system authentication would be failing despite those two options being set. I am well aware that my problem probably warrants creating a new issue, but this one is really closely related and I want to be sure I'm not missing something that should be obvious before opening a new one.
