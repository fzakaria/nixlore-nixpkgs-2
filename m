From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib: hash triggers after converting them to string in systemd-lib
Date: Sun, 07 May 2023 00:35:59 +0000
Message-ID: <230316.c1537253866@nixpkgs.nixlore.dev>
In-Reply-To: <230316@nixpkgs.nixlore.dev>
References: <230316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230316#issuecomment-1537253866
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wrvsrx I don't think you should edit the PR. Escaping the contents of this value so that we can definitely have it represent what we want without keeping other encoding errors seems at least annoying, whereas this hashing idea is a remarkably simple and functional solution. Human readability doesn't seem important to me in this case, so I'd like to hear @jian-lin's reasoning for finding that important.
