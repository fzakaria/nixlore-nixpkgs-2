From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 09 Feb 2022 15:10:24 +0000
Message-ID: <158534.c1033863271@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1033863271
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another change to vendor the DXVK patch. It’s sourced from [Gcenx/MoltenVK](https://github.com/Gcenx/MoltenVK), which appears to rebase on new releases. I don’t know how GitHub handles commits that aren’t referenced on a branch anymore, and the patch doesn’t seem to change from release to release, so it’s easier to just vendor it to avoid potentially having it go missing.
