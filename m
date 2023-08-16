From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old NixOS QEMU VM disk images no longer work
Date: Wed, 16 Aug 2023 01:44:49 +0000
Message-ID: <249300.c1679845772@nixpkgs.nixlore.dev>
In-Reply-To: <249300@nixpkgs.nixlore.dev>
References: <249300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249300#issuecomment-1679845772
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `qcow2` images can be mounted locally as shown in https://gist.github.com/shamil/62935d9b456a6f9877b5 or with https://libguestfs.org/guestmount.1.html which should expose a block device that you can use with `e2label`

cc @emilazy
