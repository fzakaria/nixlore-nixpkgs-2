From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: Provide a way to enable raw thumbnails
Date: Fri, 08 Jan 2021 11:39:26 +0000
Message-ID: <108444.c756711019@nixpkgs.nixlore.dev>
In-Reply-To: <108444@nixpkgs.nixlore.dev>
References: <108444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108444#issuecomment-756711019
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed with #108626

To enable raw thumbnails just add `nufraw-thumbnailer` to your `environment.systemPackages`.

For `nautilus` you need to ensure that you increase the size thumbnails are created for.
