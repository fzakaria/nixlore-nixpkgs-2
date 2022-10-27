From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: filestash - web-based file manager
Date: Thu, 27 Oct 2022 07:23:49 +0000
Message-ID: <169231.c1293103121@nixpkgs.nixlore.dev>
In-Reply-To: <169231@nixpkgs.nixlore.dev>
References: <169231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169231#issuecomment-1293103121
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as an offer: I have tried to start a Nix expression for Filestash, mainly to learn more about Nix derivations myself. So far, I _think_ I succeeded in getting the Go part to build properly (not so simple considering it pulls in various Xorg libs via cgo), but: I am _absolutely_ stumped when it comes to the Node part.

I tried converting the npm lockfile to Nix with multiple conversion tools and had little luck so far. In fact, I am not even able to restore the npm packages by hand using npm. I'm always getting resolution errors, even with `--force` and `--legacy-peer-deps`.

Is there maybe someone here who has ideas on how I might fix that? Otherwise, I'll likely drop the project…
