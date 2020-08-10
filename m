From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: try fixing on darwin
Date: Mon, 10 Aug 2020 13:07:05 +0000
Message-ID: <90284.c671342503@nixpkgs.nixlore.dev>
In-Reply-To: <90284@nixpkgs.nixlore.dev>
References: <90284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90284#issuecomment-671342503
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be best to "compute" the path that's being used, but it gets more complicated, as the path might contain sed-special characters.
