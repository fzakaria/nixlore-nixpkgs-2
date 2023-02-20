From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.2.0
Date: Mon, 20 Feb 2023 20:23:51 +0000
Message-ID: <217353.c1437512451@nixpkgs.nixlore.dev>
In-Reply-To: <217353@nixpkgs.nixlore.dev>
References: <217353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217353#issuecomment-1437512451
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
> ./result/bin/filius
SLF4J: Class path contains multiple SLF4J bindings.
SLF4J: Found binding in [jar:file:/nix/store/30nlhqiz2k5jgl1kyxqnqyd49bzgiwww-filius-repositor-2.2.0/org/slf4j/slf4j-jdk14/1.5.6/slf4j-jdk14-1.5.6.jar!/org/slf4j/impl/StaticLoggerBinder.class]
SLF4J: Found binding in [jar:file:/nix/store/30nlhqiz2k5jgl1kyxqnqyd49bzgiwww-filius-repositor-2.2.0/ch/qos/logback/logback-classic/1.2.3/logback-classic-1.2.3.jar!/org/slf4j/impl/StaticLoggerBinder.class]
SLF4J: See http://www.slf4j.org/codes.html#multiple_bindings for an explanation.
SLF4J: Actual binding is of type [org.slf4j.impl.JDK14LoggerFactory]
SLF4J: The requested version 1.5.6 by your slf4j binding is not compatible with [1.6, 1.7]
SLF4J: See http://www.slf4j.org/codes.html#version_mismatch for further details.
Exception in thread "main" java.lang.NullPointerException
	at filius.rahmenprogramm.Information.loadIni(Information.java:609)
	at filius.Main.starten(Main.java:93)
	at filius.Main.main(Main.java:276)
```
This is the error I'm getting when I try to run the executable. I don't understand why there can't be multiple bindings and if it is even failing because of that or because of something else.
