From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch: failed to start
Date: Wed, 15 Sep 2021 12:36:34 +0000
Message-ID: <137914.c919980198@nixpkgs.nixlore.dev>
In-Reply-To: <137914@nixpkgs.nixlore.dev>
References: <137914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137914#issuecomment-919980198
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, you are using the old elastic search version, and this setting appeared later.
I should add a conditional for this setting to only appear after version 7.
I should be able to have a look at this tomorrow.
