From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.3.4 -> 3.3.5
Date: Wed, 23 Sep 2020 08:38:52 +0000
Message-ID: <98519.c697221205@nixpkgs.nixlore.dev>
In-Reply-To: <98519@nixpkgs.nixlore.dev>
References: <98519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98519#issuecomment-697221205
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.graylog.org/post/announcing-graylog-v3-3-5 states in regards to Graylog:
> No changes since v3.3.3

Graylog started to bump all versions whenever any component (Graylog, GraylogEnterprise, or Enterprise integrations) changes.
As there was no change in either Graylog or the (unfree) Enterprise integrations plugin and we do not package GraylogEnterprise itself there is no need for us to update to 3.3.5.
