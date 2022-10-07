From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Fri, 07 Oct 2022 09:43:32 +0000
Message-ID: <194420.c1271364784@nixpkgs.nixlore.dev>
In-Reply-To: <194420@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#issuecomment-1271364784
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Graylog package is still at 3.3 and their docs say that it only works with Elasticsearch 6. Upgrading to Graylog 4.0 wouldn't help because it supports ES 7 up to 7.10.x which is already gone. 

We still use Graylog at the Flying Circus and we would prefer keeping Graylog 3.3 and ES 6 in for 22.11. We will have to maintain it anyway and can do that also in nixpkgs, if needed. We don't want to upgrade to Graylog 4 and will probably get rid of Graylog altogether next year, their change to SSPL being one of the reasons.

Another solution for the future would be to upgrade to Graylog 4.3 and use OpenSearch. I already have an experimental OpenSearch module running and want to work on it next week.
