From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Thu, 03 Jun 2021 06:47:46 +0000
Message-ID: <125404.c853617336@nixpkgs.nixlore.dev>
In-Reply-To: <125404@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#issuecomment-853617336
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Kafka support seems to be broken upstream, see https://github.com/domainaware/parsedmarc/issues/243. I'm not sure how to handle this in the options, but maybe the Kafka subsection should be commented out for now?
