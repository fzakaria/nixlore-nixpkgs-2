From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: don't fetch from mirrors
Date: Thu, 01 Jun 2023 19:13:57 +0000
Message-ID: <235421.c1572636468@nixpkgs.nixlore.dev>
In-Reply-To: <235421@nixpkgs.nixlore.dev>
References: <235421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235421#issuecomment-1572636468
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though this got my build to work, I'm not sure this is the right fix in general. If some gnu mirror returned the wrong file, we maybe should log the exact mirror we downloaded from.

Let's close this PR?
