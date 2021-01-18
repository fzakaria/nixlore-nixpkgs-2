From: "PavelNovichkov" <PavelNovichkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change file type associations in KDE
Date: Mon, 18 Jan 2021 20:52:58 +0000
Message-ID: <108240.c762466031@nixpkgs.nixlore.dev>
In-Reply-To: <108240@nixpkgs.nixlore.dev>
References: <108240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108240#issuecomment-762466031
X-GitHub-Login: PavelNovichkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same issue. As a workaround, manually removing the ksycoca cache with `rm ~/.cache/ksycoca5_*` after changing file type associations fixes the problem for me.
