From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/postgresql: correct manual
Date: Fri, 18 Feb 2022 13:27:17 +0000
Message-ID: <160380.c1044527323@nixpkgs.nixlore.dev>
In-Reply-To: <160380@nixpkgs.nixlore.dev>
References: <160380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160380#issuecomment-1044527323
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would you think about
```
Note that upgrading your PostgreSQL version requires a database dump and reload (see below), so NixOS cannot update <xref linkend="opt-services.postgresql.package"/> automatically to the most recent release of PostgreSQL. For more control and less fragile configuration, it is recommended that you specify <xref linkend="opt-services.postgresql.package"/> manually. Otherwise, the version of PostgreSQL is tied to <link xlink:href="options.html#opt-system.stateVersion">stateVersion</link>. 
```
I'm not opposed to recommending it, I just took issue with the way the documentation said it was *required*.
