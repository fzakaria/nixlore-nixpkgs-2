From: "john-consumable" <john-consumable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: Update to v7
Date: Sun, 29 Aug 2021 18:12:36 +0000
Message-ID: <105221.c907841792@nixpkgs.nixlore.dev>
In-Reply-To: <105221@nixpkgs.nixlore.dev>
References: <105221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105221#issuecomment-907841792
X-GitHub-Login: john-consumable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at this and I came up with a minimum patch that builds and runs (#136109), but I am totally unsure if the correct integrations are built. It looks like there is a lot of new build machinery using [invoke](http://www.pyinvoke.org/) (see [the datadog-agent tasks directory](https://github.com/DataDog/datadog-agent/tree/main/tasks)).
