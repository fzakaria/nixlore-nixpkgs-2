From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.2.4 -> 2.6.1
Date: Sat, 21 Nov 2020 17:53:32 +0000
Message-ID: <104496.r535983504@nixpkgs.nixlore.dev>
In-Reply-To: <104496@nixpkgs.nixlore.dev>
References: <104496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104496#pullrequestreview-535983504
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr 104496` this fails for me with:

```
[nix-shell:~/.cache/nixpkgs-review/pr-104496]$ tautulli                                                                                                                                                             
Cannot write to the data directory: /nix/store/n7cnbn1a3f403aw5jnzkkqh41bpq23jf-Tautulli-2.6.1/libexec/tautulli. Exiting...
```
