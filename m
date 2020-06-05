From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Issuing multiple certificates fails due to wrong file permissions
Date: Fri, 05 Jun 2020 11:42:19 +0000
Message-ID: <89502.c639430179@nixpkgs.nixlore.dev>
In-Reply-To: <89502@nixpkgs.nixlore.dev>
References: <89502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89502#issuecomment-639430179
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're going to be fixing this very soon. The plan is to remove the user/group options for certificates, and create an `acme` user and group. You can then add the likes of your `nginx` and `service2` users to the acme group and they will have certificate access.

This is open to criticism/discussion at the moment. Feel free to chime in, @NixOS/acme
