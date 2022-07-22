From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modelio: init at 5.1.0
Date: Fri, 22 Jul 2022 18:20:47 +0000
Message-ID: <154188.c1192828936@nixpkgs.nixlore.dev>
In-Reply-To: <154188@nixpkgs.nixlore.dev>
References: <154188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154188#issuecomment-1192828936
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ./result/modelio
18:16:34,276 |-INFO in ch.qos.logback.classic.LoggerContext[default] - Could NOT find resource [logback.groovy]
18:16:34,276 |-INFO in ch.qos.logback.classic.LoggerContext[default] - Could NOT find resource [logback-test.xml]
18:16:34,276 |-INFO in ch.qos.logback.classic.LoggerContext[default] - Found resource [logback.xml] at [bundleresource://434.fwk1682733268:1/logback.xml]
18:16:34,288 |-INFO in ch.qos.logback.core.joran.spi.ConfigurationWatchList@5b78fdb1 - URL [bundleresource://434.fwk1682733268:1/logback.xml] is not of type file
18:16:34,321 |-INFO in ch.qos.logback.core.joran.action.AppenderAction - About to instantiate appender of type [ch.qos.logback.core.rolling.RollingFileAppender]
18:16:34,323 |-INFO in ch.qos.logback.core.joran.action.AppenderAction - Naming appender as [LOGFILE]
18:16:34,385 |-INFO in c.q.l.core.rolling.TimeBasedRollingPolicy - No compression will be used
18:16:34,387 |-INFO in c.q.l.core.rolling.TimeBasedRollingPolicy - Will use the pattern /home/yuu/.modelio/5.1/modelio-%d{yyyy-MM-dd}-%i.log for the active file
18:16:34,390 |-INFO in ch.qos.logback.core.rolling.SizeAndTimeBasedFNATP@f14e5bf - The date pattern is 'yyyy-MM-dd' from file name pattern '/home/yuu/.modelio/5.1/modelio-%d{yyyy-MM-dd}-%i.log'.
18:16:34,390 |-INFO in ch.qos.logback.core.rolling.SizeAndTimeBasedFNATP@f14e5bf - Roll-over at midnight.
18:16:34,399 |-INFO in ch.qos.logback.core.rolling.SizeAndTimeBasedFNATP@f14e5bf - Setting initial period to Fri Jul 22 18:16:34 BRT 2022
18:16:34,402 |-INFO in ch.qos.logback.core.joran.action.NestedComplexPropertyIA - Assuming default type [ch.qos.logback.classic.encoder.PatternLayoutEncoder] for [encoder] property
18:16:34,417 |-INFO in ch.qos.logback.core.rolling.RollingFileAppender[LOGFILE] - Active log file name: /home/yuu/.modelio/5.1/modelio-2022-07-22-0.log
18:16:34,418 |-INFO in ch.qos.logback.core.rolling.RollingFileAppender[LOGFILE] - File property is set to [null]
18:16:34,419 |-INFO in ch.qos.logback.core.joran.action.AppenderAction - About to instantiate appender of type [ch.qos.logback.core.ConsoleAppender]
18:16:34,420 |-INFO in ch.qos.logback.core.joran.action.AppenderAction - Naming appender as [STDOUT]
18:16:34,422 |-INFO in ch.qos.logback.core.joran.action.NestedComplexPropertyIA - Assuming default type [ch.qos.logback.classic.encoder.PatternLayoutEncoder] for [encoder] property
18:16:34,423 |-INFO in ch.qos.logback.classic.joran.action.RootLoggerAction - Setting level of ROOT logger to TRACE
18:16:34,423 |-INFO in ch.qos.logback.core.joran.action.AppenderRefAction - Attaching appender named [STDOUT] to Logger[ROOT]
18:16:34,424 |-INFO in ch.qos.logback.core.joran.action.AppenderRefAction - Attaching appender named [LOGFILE] to Logger[ROOT]
18:16:34,424 |-INFO in ch.qos.logback.classic.joran.action.ConfigurationAction - End of configuration.
18:16:34,425 |-INFO in ch.qos.logback.classic.joran.JoranConfigurator@24fabd0f - Registering current configuration as safe fallback point
18:16:35.024 INFO  l.w.PluginLogger - Changing log level from ERROR to DEBUG
18:16:35.028 DEBUG LogService       - Initializing 'org.modelio.platform.preferences' plugin preferences ...
18:16:35.034 DEBUG LogService       -  - Initializing default values from 'org.modelio.app.admtool'...
18:16:35.035 DEBUG LogService       -    - default pref value 'Log.LogLevel'='3'
18:16:35.035 DEBUG LogService       -    - default pref value 'AdmTools.Show'='false'
18:16:35.035 DEBUG LogService       -  - Initializing default values from 'org.modelio.app.module.catalog'...
18:16:35.035 DEBUG LogService       -    - default pref value 'ModuleCatalog.ShowCompatible'='true'
18:16:35.036 DEBUG LogService       -    - default pref value 'ModuleCatalog.ShowLatest'='true'
18:16:35.036 DEBUG LogService       -  - Initializing default values from 'org.modelio.app.update.ext_org'...
18:16:35.037 DEBUG LogService       -    - default pref value 'Update.Site'='https://www.modelio.org/updates'
18:16:35.037 INFO  l.w.PluginLogger - Changing log level from DEBUG to ERROR
18:16:35.053 DEBUG l.w.PluginLogger - Leaving DEBUG log level
java.lang.Throwable: Log level change stack trace
	at org.modelio.platform.utils.log.writers.PluginLogger.setLogLevel(PluginLogger.java:295)
18:16:35.054 INFO  l.w.PluginLogger - Changing log level from ERROR to INFO
18:16:35.121 INFO  LogService       - Modelio by modelio.org
18:16:35.136 INFO  LogService       - Modelio version            : '5.1.00'
18:16:35.137 INFO  LogService       - Modelio runtime data path  : '/home/yuu/.modelio/5.1'
18:16:35.137 INFO  LogService       - Modelio module catalog path: '/home/yuu/.modelio/5.1/modules'
18:16:35.137 INFO  LogService       - Modelio macro  catalog path: '/home/yuu/.modelio/5.1/macros'
18:16:35.138 INFO  LogService       - Instance location: file:/home/yuu/.modelio/5.1/opensource-cache/data/
18:16:35.139 INFO  LogService       - Command line arguments = '-clearPersistedState '
18:16:35.434 INFO  LogService       - Trusted server certificates store is '/home/yuu/.modelio/5.1/servercerts.db'
18:16:38.099 INFO  LogService       - SWAP is ENABLED
18:16:38.788 INFO  LogService       - Changing workspace to: /home/yuu/modelio/workspace
18:16:39.212 INFO  LogService       - Running batch: project=null create=false workspace=null

(Modelio 4:401269): Gtk-WARNING **: 18:16:41.262: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
18:16:42.294 INFO  LogService       - New project..
18:16:45.840 TRACE modelio.core     - ModuleXmlExtractor: Rewrite '/home/yuu/.modelio/5.1/opensource-cache/conf/org.eclipse.osgi/300/data/extracted/staticModel.ramc' from '/home/yuu/.modelio/5.1/opensource-cache/conf/org.eclipse.osgi/300/0/.cp/module.xml'
18:16:45.875 ERROR LogService       - null
java.lang.reflect.InvocationTargetException: null
	at org.eclipse.jface.operation.ModalContext.run(ModalContext.java:401)
Caused by: java.lang.NoClassDefFoundError: javax/xml/bind/JAXBException
	at org.modelio.gproject.module.catalog.ModuleXmlExtractor.extractModuleXmlContent(ModuleXmlExtractor.java:168)
Caused by: java.lang.ClassNotFoundException: javax.xml.bind.JAXBException cannot be found by org.modelio.core.project.data_5.1.0.202207221600
	at org.eclipse.osgi.internal.loader.BundleLoader.findClassInternal(BundleLoader.java:511)
```
- https://www.studytonight.com/post/solved-javalangnoclassdeffounderror-javaxxmlbindjaxbexception-in-java-11
- https://mkyong.com/java/java-lang-noclassdeffounderror-javax-xml-bind-jaxbexception/
- https://stackoverflow.com/questions/43574426/how-to-resolve-java-lang-noclassdeffounderror-javax-xml-bind-jaxbexception
- https://stackoverflow.com/questions/43574426/how-to-resolve-java-lang-noclassdeffounderror-javax-xml-bind-jaxbexception
