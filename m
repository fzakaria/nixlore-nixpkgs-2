From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.12 -> 21.04
Date: Fri, 25 Jun 2021 00:20:04 +0000
Message-ID: <122569.c868090937@nixpkgs.nixlore.dev>
In-Reply-To: <122569@nixpkgs.nixlore.dev>
References: <122569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122569#issuecomment-868090937
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the license for this should be `gpl2Plus` according to the files' license headers; oddly, though, there are a few (such as [src/mod_mqtt_ws.erl](https://github.com/processone/ejabberd/blob/b860a25c82515ba51b044e13ea4e040e3b9bbc41/src/mod_mqtt_ws.erl)) that claim to be apache v2...
