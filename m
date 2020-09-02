From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Wed, 02 Sep 2020 13:48:46 +0000
Message-ID: <96624.c685749663@nixpkgs.nixlore.dev>
In-Reply-To: <96624@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#issuecomment-685749663
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And now I've got a problem : 
oslo-config test requires olsotest.
oslotest requires stestr.
stestr requires subunit2sql.
subunit2sql requires oslo-config >= 4.0.0

What should I do ?
I could make an oslo-config-no-check, make subunit2sql require it and then the rest would follow up.
