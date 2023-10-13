From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] briar-desktop: 0.5.0-beta -> 0.6.0-beta
Date: Fri, 13 Oct 2023 09:43:49 +0000
Message-ID: <260649.c1761227827@nixpkgs.nixlore.dev>
In-Reply-To: <260649@nixpkgs.nixlore.dev>
References: <260649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260649#issuecomment-1761227827
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cant add my phone as a contact. And i do get the following error on 0.5.0-beta and 0.6.0-beta:
```
2023-10-13 11:39:45,890 [main] INFO  org.briarproject.briar.desktop.Main - This is briar-desktop version 0.6.0-beta
2023-10-13 11:39:45,892 [main] INFO  org.briarproject.briar.desktop.Main - Build info:
2023-10-13 11:39:45,892 [main] INFO  org.briarproject.briar.desktop.Main -   Git hash 4cfd685a108890a47a100310204f8a9b450e3087
2023-10-13 11:39:45,893 [main] INFO  org.briarproject.briar.desktop.Main -   Commit time 2023-08-31 15:38:18
2023-10-13 11:39:45,893 [main] INFO  org.briarproject.briar.desktop.Main -   Tag 0.6.0-beta
2023-10-13 11:39:48,311 [AWT-EventQueue-0] INFO  o.b.b.d.n.l.LibnotifyNotificationProvider - Notification server capabilities: actions, body, body-markup, icon-static, persistence, sound
2023-10-13 11:39:56,841 [pool-1-thread-3] WARN  o.b.bramble.plugin.PluginManagerImpl - Plugin org.briarproject.bramble.tor did not start
2023-10-13 11:39:56,842 [pool-1-thread-3] WARN  o.b.bramble.plugin.PluginManagerImpl - org.briarproject.bramble.api.plugin.PluginException: java.io.IOException: Cannot run program "/home/user/.briar/desktop/tor/tor" (in directory "/home/user/.briar/desktop/tor"): error=2, No such file or directory
org.briarproject.bramble.api.plugin.PluginException: java.io.IOException: Cannot run program "/home/user/.briar/desktop/tor/tor" (in directory "/home/user/.briar/desktop/tor"): error=2, No such file or directory
	at org.briarproject.bramble.plugin.tor.TorPlugin.start(TorPlugin.java:204)
	at org.briarproject.bramble.plugin.PluginManagerImpl$PluginStarter.run(PluginManagerImpl.java:232)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
	at java.base/java.lang.Thread.run(Thread.java:1589)
Caused by: java.io.IOException: Cannot run program "/home/user/.briar/desktop/tor/tor" (in directory "/home/user/.briar/desktop/tor"): error=2, No such file or directory
	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1143)
	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1073)
	at org.briarproject.onionwrapper.AbstractTorWrapper.start(AbstractTorWrapper.java:156)
	at org.briarproject.onionwrapper.UnixTorWrapper.start(UnixTorWrapper.java:14)
	at org.briarproject.bramble.plugin.tor.TorPlugin.start(TorPlugin.java:198)
	... 4 common frames omitted
Caused by: java.io.IOException: error=2, No such file or directory
	at java.base/java.lang.ProcessImpl.forkAndExec(Native Method)
	at java.base/java.lang.ProcessImpl.<init>(ProcessImpl.java:319)
	at java.base/java.lang.ProcessImpl.start(ProcessImpl.java:249)
	at java.base/java.lang.ProcessBuilder.start(ProcessBuilder.java:1110)
	... 8 common frames omitted
```
