From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.catboost: 1.0.5 -> 1.1.1"
Date: Mon, 24 Apr 2023 15:28:50 +0000
Message-ID: <224873.c1520392963@nixpkgs.nixlore.dev>
In-Reply-To: <224873@nixpkgs.nixlore.dev>
References: <224873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224873#issuecomment-1520392963
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.
I think the previous updates were made by the bulk update, so you may need to add the following:
```nix
  passthru = {
    # Do not update to catboost 1.1.x because the patch doesn't apply cleanly
    skipBulkUpdate = true;
  };
```
besides that, LGTM
