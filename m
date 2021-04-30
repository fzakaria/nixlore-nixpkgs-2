From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rich: make `ipywidgets` dependency optional
Date: Fri, 30 Apr 2021 17:34:28 +0000
Message-ID: <121243.c830250216@nixpkgs.nixlore.dev>
In-Reply-To: <121243@nixpkgs.nixlore.dev>
References: <121243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121243#issuecomment-830250216
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth checking first whether there's any (significant) difference between the outputs of a derivation built with and without `ipywidgets` in case the installer does anything conditionally.
