From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: cleanup
Date: Fri, 05 Mar 2021 04:03:27 +0000
Message-ID: <115158.c791136650@nixpkgs.nixlore.dev>
In-Reply-To: <115158@nixpkgs.nixlore.dev>
References: <115158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115158#issuecomment-791136650
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance we can get libdvdcss libdvdnav libdvdread working properly instead? Ideally we build them separately (that was the idea behind `kodiDependency`) and then patch the cmake files to find them.
