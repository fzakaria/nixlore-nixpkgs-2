From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin actions to a full length commit SHA
Date: Sat, 02 Oct 2021 23:58:31 +0000
Message-ID: <140301.c932836011@nixpkgs.nixlore.dev>
In-Reply-To: <140301@nixpkgs.nixlore.dev>
References: <140301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140301#issuecomment-932836011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as they would need to generate a SHA-1 collision for a valid Git object payload.

At least with short shas this is **not** possible on GitHub and you get a 404 instead the collisioned hash.
