From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.nautilus-python: no module named gi
Date: Sat, 30 Oct 2021 08:08:37 +0000
Message-ID: <121077.c955170211@nixpkgs.nixlore.dev>
In-Reply-To: <121077@nixpkgs.nixlore.dev>
References: <121077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121077#issuecomment-955170211
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you make sure `NAUTILUS_EXTENSION_DIR` is updated? It worked for me with gsconnect extension.

I chose that method because pygobject is really nautilus-python dependency, not nautilus one.
