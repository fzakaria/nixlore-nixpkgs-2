From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Sun, 12 Mar 2023 16:35:56 +0000
Message-ID: <194420.c1465243137@nixpkgs.nixlore.dev>
In-Reply-To: <194420@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#issuecomment-1465243137
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's also remove elasticsearch7, it is going to EOL two months into the 23.05 release. https://endoflife.date/elasticsearch

For graylog someone would need to update to the 5.x series, which supports opensearch 1.x, which would also need to be packaged. But at least that is supported until 2023/12. https://endoflife.date/opensearch

for graylog @fadenb @dpausp 
for elasticsearch7 @basvandijk @apeschar
