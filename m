From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GH Action: merge staging(-next) periodically
Date: Fri, 27 Nov 2020 14:55:55 +0000
Message-ID: <105153.c734873095@nixpkgs.nixlore.dev>
In-Reply-To: <105153@nixpkgs.nixlore.dev>
References: <105153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105153#issuecomment-734873095
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to restrict this to run on the main NixOS/nixpkgs repo (e.g. `if: github.repository == ‘NixOS/nixpkgs’`)
