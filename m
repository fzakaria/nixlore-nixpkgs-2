From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Wed, 09 Jun 2021 22:50:30 +0000
Message-ID: <111616.c858151620@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-858151620
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto staging now and started a new evaluation. Since I didn't find any other broken packages (see https://hydra.nixos.org/eval/1673862) I think we're mostly done with the "fix fallout" phase.

The following things have to be done

* Review of the changes (especially my changes to the stdenv bootstrap!)
* Build a new bootstrap tarball, upload it to tarballs.nixos.org (and perhaps run a last Hydra eval)

cc @vcunat @FRidh @Ericson2314 it'd be very nice if you could take a look :)
