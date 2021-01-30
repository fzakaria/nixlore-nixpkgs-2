From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt_5_9_0: mark as insecure
Date: Sat, 30 Jan 2021 16:36:21 +0000
Message-ID: <111322.c770240739@nixpkgs.nixlore.dev>
In-Reply-To: <111322@nixpkgs.nixlore.dev>
References: <111322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111322#issuecomment-770240739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This affects nixops because it is still using Python 2.

It should already be unbuiltable in nixpkgs because cryptography is marked as insecure.
