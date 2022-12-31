From: "actionshrimp" <actionshrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Sat, 31 Dec 2022 11:44:59 +0000
Message-ID: <105221.c1368205018@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-1368205018
X-GitHub-Login: actionshrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar - yeah some of them make it in ok, but some modules are missing, notably `checks` and `base` which lead to errors like the one I pasted above. I guess these should come from here: https://github.com/DataDog/integrations-core/tree/master/datadog_checks_base/datadog_checks ?
