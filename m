From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix: 7.0.0 -> 7.0.1
Date: Sat, 25 Dec 2021 02:22:54 +0000
Message-ID: <150366.c1000960559@nixpkgs.nixlore.dev>
In-Reply-To: <150366@nixpkgs.nixlore.dev>
References: <150366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150366#issuecomment-1000960559
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Changes from 7.0.0 to 7.0.1
---------------------------

** Improvement
    * [FELIX-6287] - Support running on module path
    * [FELIX-6398] - Update framework packages to osgi.core 8

** Bug
    * [FELIX-6416] - Special case JDK9+ URLClassLoader url resource loading
    * [FELIX-6430] - Felix uses sun.misc.Unsafe, crashed on JDK 17
```

Tested according to last update PR (#118572), which stalled for 4 months.

> builds and there's a java file in bin
