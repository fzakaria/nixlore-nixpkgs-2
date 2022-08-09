From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modelio: init at 5.1.0
Date: Tue, 09 Aug 2022 17:10:53 +0000
Message-ID: <154188.c1209646987@nixpkgs.nixlore.dev>
In-Reply-To: <154188@nixpkgs.nixlore.dev>
References: <154188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154188#issuecomment-1209646987
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
14:06:36.842 DEBUG m.a.propertyview - PropertyView panel extension: id=org.modelio.propertyview.panels.fragment.properties 'Model'
14:06:36.856 DEBUG m.a.propertyview - PropertyView panel extension: id=org.modelio.propertyview.panels.panel2 'Element'
14:06:36.875 DEBUG m.a.propertyview - PropertyView panel extension: id=org.modelio.propertyview.panels.panel3 'Notes and constraints'
14:06:37.107 ERROR LogService       - Unhandled exception caught by SWT: org.eclipse.swt.SWTError: No more handles because no underlying browser available.
   SWT on GTK 2.x detected. It is reccomended to use SWT on GTK 3.x and Webkit2 API.

14:06:37.119 DEBUG LogService       - No more handles because no underlying browser available.
   SWT on GTK 2.x detected. It is reccomended to use SWT on GTK 3.x and Webkit2 API.

org.eclipse.swt.SWTError: No more handles because no underlying browser available.
   SWT on GTK 2.x detected. It is reccomended to use SWT on GTK 3.x and Webkit2 API.

	at org.eclipse.swt.SWT.error(SWT.java:4621)
14:06:39.098 DEBUG LogService       - script engine : python 2.7 (jython 2.7.0)
14:07:52.351 INFO  LogService       - Opening project configurator
14:07:55.674 ERROR LogService       - Unhandled exception caught by SWT: org.eclipse.swt.SWTError: No more handles because no underlying browser available.
   SWT on GTK 2.x detected. It is reccomended to use SWT on GTK 3.x and Webkit2 API.

14:07:55.688 DEBUG LogService       - No more handles because no underlying browser available.
   SWT on GTK 2.x detected. It is reccomended to use SWT on GTK 3.x and Webkit2 API.

org.eclipse.swt.SWTError: No more handles because no underlying browser available.
   SWT on GTK 2.x detected. It is reccomended to use SWT on GTK 3.x and Webkit2 API.

	at org.eclipse.swt.SWT.error(SWT.java:4621)
```

https://github.com/ModelioOpenSource/Modelio/issues/16
https://github.com/ModelioOpenSource/Modelio/issues/11#issuecomment-765397450

https://igorfortes.com/index.php/2020/05/25/solucao-para-erro-gtk-3-issues-with-swt-no-pentaho-no-linux-xubuntu/
https://hdscorp.force.com/Community/s/question/0D52S00007z8hSbSAI/pdi-spoon-throws-error-with-xubuntu-ubuntu-2004no-more-handles-because-no-underlying-browser-available-swt-on-gtk-2x-detected-it-is-reccomended-to-use-swt-on-gtk-3x-and-webkit2-api
