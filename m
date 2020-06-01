From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: fix broken patch hash
Date: Mon, 01 Jun 2020 21:28:41 +0000
Message-ID: <89326.c637114453@nixpkgs.nixlore.dev>
In-Reply-To: <89326@nixpkgs.nixlore.dev>
References: <89326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89326#issuecomment-637114453
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not that much, but I've certainly seen these parts change on some git upgrades:
```
@@ -537,26 +537,26 @@ _libssh2_packet_add(LIBSSH2_SESSION * session, unsigned char *data,
```
