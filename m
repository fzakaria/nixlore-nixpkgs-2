From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [DRAFT] Add 1Password-GUI with BrowserHelper & KeyringHelper-Support
Date: Tue, 20 Jul 2021 15:22:48 +0000
Message-ID: <130652.c883481750@nixpkgs.nixlore.dev>
In-Reply-To: <130652@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652#issuecomment-883481750
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for your recommendations, I will update the code according when getting feedback from 1Password/a fixed release. I tried two ways, updating the existing derivation with new after-install instructions from bash-script and using existing electron derivation (even I don't know which major is used? 13 worked) which should be easier to update/maintain.

As currently both solutions are not fully working, I stashed the changes to get help in 1Password-community.
