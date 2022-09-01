From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 01 Sep 2022 18:05:57 +0000
Message-ID: <176025.c1234614759@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1234614759
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just  a question, does  this module require the database password to be written in the config file who is readable by everyone if you want to use a postgresql database ?

On my personal module, I’ve chosen to use a postgresql database by default and you just need to write your database password in ${dataDir}/db-password. (or use sqlite).
