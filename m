From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arianna: init at 1.0.0
Date: Fri, 21 Apr 2023 15:37:53 +0000
Message-ID: <226105.c1518012272@nixpkgs.nixlore.dev>
In-Reply-To: <226105@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105#issuecomment-1518012272
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It starts now, but it doesn't show any cover images for any of my epubs.

![image](https://user-images.githubusercontent.com/3314323/233677392-08fb4cf6-f8c2-45c0-9101-4bd3c54c5480.png)

It does log some errors for saving cover images:

Console output
```console
❯ arianna 
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
QApplication: invalid style override 'adwaita' passed, ignoring it.
        Available styles: Windows, Fusion
search started
Unsupported metadata tag "description"
org.kde.arianna: Error saving image "/home/felschr/.cache/arianna/covers/9781101658055.jpg"
Unsupported metadata tag "description"
org.kde.arianna: Error saving image "/home/felschr/.cache/arianna/covers/9781101157879.jpg"
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781101658055.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781101157879.jpg
org.kde.arianna: Error saving image "/home/felschr/.cache/arianna/covers/urn_uuid_5ca1d576-8986-4c35-abda-f1cc7962bb90.jpg"
org.kde.arianna: Error saving image "/home/felschr/.cache/arianna/covers/urn_uuid_d5070ed1-fad9-48cc-a871-36c1e4e3c976.jpg"
Broken filename passed to function
Broken filename passed to function
org.kde.arianna: Error saving image "/home/felschr/.cache/arianna/covers/9781733672719\u00009781733672719.jpg"
Broken filename passed to function
Broken filename passed to function
Broken filename passed to function
org.kde.arianna: Error saving image "/home/felschr/.cache/arianna/covers/urn_uuid_aa45d95f-118a-408a-a842-bffad5927acd.jpg"
Unsupported metadata tag ""
Asked for unknown item "" ("id-idm140737313764736", "id-idm140737313714080", "html-css", "id-idm140737314091408", "id-idm140737314618352", "
id-idm140737313635344", "id-idm140737313582336", "id-idm140737314362032", "id-idm140737313518704", "ncx", "id-idm140737313933920", "id-idm14
0737313825664", "id-idm140737314262784", "id-idm140737314843680", "id-idm140737313988192", "id-idm140737314797136", "id-idm140737314808400",
 "id-idm140737313396464", "id-idm140737313468176", "htmltoc", "id-idm140737314686288", "id-idm140737314529920", "docbook-css", "id-idm140737
314158304", "id-idm140737314432192", "id-idm140737314039472")
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781733672719%00978173367
2719.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_5ca1d576-8986-4c
35-abda-f1cc7962bb90.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_d5070ed1-fad9-48
cc-a871-36c1e4e3c976.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_aa45d95f-118a-40
8a-a842-bffad5927acd.jpg
Broken filename passed to function
Broken filename passed to function
Broken filename passed to function
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781101658055.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781101157879.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_5ca1d576-8986-4c
35-abda-f1cc7962bb90.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_d5070ed1-fad9-48
cc-a871-36c1e4e3c976.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781733672719%00978173367
2719.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_aa45d95f-118a-40
8a-a842-bffad5927acd.jpg
Broken filename passed to function
Broken filename passed to function
Broken filename passed to function
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781733672719%00978173367
2719.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781101658055.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/9781101157879.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_aa45d95f-118a-40
8a-a842-bffad5927acd.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_5ca1d576-8986-4c
35-abda-f1cc7962bb90.jpg
qrc:/content/ui/GridBrowserDelegate.qml:117:13: QML Image: Cannot open: file:///home/felschr/.cache/arianna/covers/urn_uuid_d5070ed1-fad9-48
cc-a871-36c1e4e3c976.jpg
```
