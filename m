From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Fri, 18 Jun 2021 15:34:00 +0000
Message-ID: <118348.c864121639@nixpkgs.nixlore.dev>
In-Reply-To: <118348@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#issuecomment-864121639
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pschyska By all means, please go ahead. I've pretty much given up on this, and just use IntelliJ/android-studio for kotlin now. As for emacs, I consistently get an odd error that looks like this:
```
Command "kotlin-language-server" is present on the path.
Found the following clients for /home/miyuki/.bin/kotlin-quick-start/src/main/kotlin/quick/start/App.kt: (server-id kotlin-ls, priority -1)
The following clients were selected based on priority: (server-id kotlin-ls, priority -1)
main      Adding script definitions [ScriptTemplateWithArgs]
main      Kotlin Language Server: Version 1.1.1
main      Connected to client
async0    Internal error: java.lang.NullPointerException: folders must not be null
java.util.concurrent.CompletionException: java.lang.NullPointerException: folders must not be null
	at java.base/java.util.concurrent.CompletableFuture.encodeThrowable(CompletableFuture.java:314)
	at java.base/java.util.concurrent.CompletableFuture.completeThrowable(CompletableFuture.java:319)
	at java.base/java.util.concurrent.CompletableFuture$AsyncSupply.run(CompletableFuture.java:1702)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1128)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:628)
	at java.base/java.lang.Thread.run(Thread.java:834)
Caused by: java.lang.NullPointerException: folders must not be null
	at org.javacs.kt.KotlinLanguageServer$initialize$1.invoke(KotlinLanguageServer.kt:98)
	at org.javacs.kt.KotlinLanguageServer$initialize$1.invoke(KotlinLanguageServer.kt:22)
	at org.javacs.kt.util.AsyncExecutorKt$sam$java_util_function_Supplier$0.get(AsyncExecutor.kt)
	at java.base/java.util.concurrent.CompletableFuture$AsyncSupply.run(CompletableFuture.java:1700)
	... 3 more
```
I'm not at all a java developer, and my use case for kotlin is only developing android apps, so I decided to give up on this and just switch to android studio.
