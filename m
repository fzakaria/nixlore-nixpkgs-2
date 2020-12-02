From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.3.9 -> 4.0.1
Date: Wed, 02 Dec 2020 07:42:09 +0000
Message-ID: <105645.r542565623@nixpkgs.nixlore.dev>
In-Reply-To: <105645@nixpkgs.nixlore.dev>
References: <105645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105645#pullrequestreview-542565623
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The license of Graylog changed to an *unfree* license from version from 3.x to 4.x.

We should not allow this update without a clear transition strategy and/or providing both versions in parallel for a release or two. 

That aside, I personally will not invest any time/energy in maintaining Graylog with an unfree license in NixOS (but am happy to keep the 3.x branch up to date as before).
