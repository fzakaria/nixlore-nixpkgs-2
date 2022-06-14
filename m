From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Tue, 14 Jun 2022 10:55:05 +0000
Message-ID: <172928.c1155027675@nixpkgs.nixlore.dev>
In-Reply-To: <172928@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#issuecomment-1155027675
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that after this PR the jitsi_external_api.min.js is removed. Jitsi doesn't work anymore due to missing files.

https://github.com/vector-im/element-web/blob/2ea12ea68d35dcbe1a415970bde802be06ce9c60/src/vector/jitsi/index.html#L21

https://github.com/vector-im/element-web/blob/d7813c09d95e3a142f4e09a57483a39f8d1aa8c1/scripts/build-jitsi.js#L24
