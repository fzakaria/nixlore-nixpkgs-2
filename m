From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: put the different ansible versions in the python-packages set.
Date: Sun, 18 Apr 2021 15:28:09 +0000
Message-ID: <119609.c822009702@nixpkgs.nixlore.dev>
In-Reply-To: <119609@nixpkgs.nixlore.dev>
References: <119609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119609#issuecomment-822009702
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansible may need some libraries to work at all (for instance in my case, the kubernetes module requires openshift which I packaged but haven't upstreamed yet).
