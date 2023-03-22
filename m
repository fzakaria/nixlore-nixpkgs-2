From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Wed, 22 Mar 2023 15:54:05 +0000
Message-ID: <222236.c1479831395@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1479831395
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm interesting - rebuilt with a commit earlier than this one and observed bad font rendering. Maybe there were more changes predating this PR that broke things?
Thanks for the suggestion - rebuilt on master now and removed the option altogether. Looks OK now on X1 Nano, but traveling without external screens to test on 2x scale.
