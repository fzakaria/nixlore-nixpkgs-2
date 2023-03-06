From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Mon, 06 Mar 2023 12:52:16 +0000
Message-ID: <219275.c1456076571@nixpkgs.nixlore.dev>
In-Reply-To: <219275@nixpkgs.nixlore.dev>
References: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275#issuecomment-1456076571
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. It's only relevant if you want to reproduce the same package listing at a later time. If I understand correctly, it's only used once to generate package lists, which are then stored in the nixpkgs git repo. So that should cover the reproducibility aspect, and there's no need for the frozen url-s.
