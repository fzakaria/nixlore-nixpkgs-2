From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/coq-packages: remove dontDistribute
Date: Sun, 02 May 2021 18:03:25 +0000
Message-ID: <121515.c830847540@nixpkgs.nixlore.dev>
In-Reply-To: <121515@nixpkgs.nixlore.dev>
References: <121515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121515#issuecomment-830847540
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben Your PR breaks compcert because the latter contains a configure check that verifies that the version of Coq is comprised between 8.8.0 and 8.12.1. This can be worked around by passing `-ignore-coq-version` to `./configure`.
