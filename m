From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Tue, 05 May 2026 22:24:38 +0000
Message-ID: <136998.c4383611326@nixpkgs.nixlore.dev>
In-Reply-To: <136998@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#issuecomment-4383611326
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, the JDownloader repo is accessible _without a password_ using `subversion` at `svn://svn.jdownloader.org/jdownloader`.
The file [`MyJDownloaderClient/License My JDownloader Client.txt`](https://github.com/user-attachments/files/27417649/License.My.JDownloader.Client.txt) mentions AGPL 3.0 for noncommercial usage.
This same file also says
```
=== 3rd Party Licences ===
    Some parts of the [The Product] use or reference 3rd party libraries and classes. These parts may have different licensing conditions. Please check the *.license and *.info files of included libraries
    to ensure that they are compatible to your use-case. Further more, some *.java have their own license. In this case, they have their license terms in the java file header.
```
`find -type f -name '*.info' -o -name '*.license'`
```
find -type f -name '*.info' -o -name '*.license'
./trunk/themes/themes/simple/org/jdownloader/images/icons8.license
./trunk/themes/themes/standard/org/jdownloader/images/black-friday.png.license
./trunk/themes/themes/standard/org/jdownloader/images/beer.png.license
./trunk/themes/themes/standard/org/jdownloader/images/modem.png.license
./trunk/themes/themes/standard/org/jdownloader/images/valentine.png.license
./trunk/themes/themes/standard/org/jdownloader/images/rar.png.license
./trunk/themes/themes/standard/org/jdownloader/images/mediaplayer.png.license
./trunk/themes/themes/standard/org/jdownloader/images/xmas-gift.png.license
./trunk/themes/themes/standard/org/jdownloader/images/log.png.license
./trunk/themes/themes/standard/org/jdownloader/images/halloween.png.license
./trunk/themes/themes/standard/org/jdownloader/images/file.png.license
./trunk/themes/themes/standard/org/jdownloader/images/test.png.license
./trunk/themes/themes/standard/org/jdownloader/images/extract.png.license
./trunk/themes/themes/standard/org/jdownloader/images/champagne.png.license
./trunk/themes/themes/standard/org/jdownloader/images/thumbs-up.png.license
./trunk/themes/themes/standard/org/jdownloader/images/easter-egg.png.license
./trunk/themes/themes/standard/org/jdownloader/images/harddisk.png.license
./trunk/themes/themes/standard/org/jdownloader/images/console.png.license
./trunk/themes/themes/standard/org/jdownloader/images/desktop.png.license
./trunk/themes/themes/standard/org/jdownloader/images/thumbs-down.png.license
./trunk/themes/themes/standard/org/jdownloader/images/exttable/widthLocked.png.license
./trunk/themes/themes/standard/org/jdownloader/images/exttable/resetColumns.png.license
./trunk/themes/themes/standard/org/jdownloader/images/exttable/columnButton.png.license
./trunk/themes/themes/standard/org/jdownloader/images/confirmSelectedLinks.png.license
./trunk/themes/themes/standard/org/jdownloader/images/restart.png.license
./trunk/themes/themes/standard/org/jdownloader/images/logo/ffmpeg.png.license
./trunk/themes/themes/standard/org/jdownloader/images/logo/dlc.png.license
./trunk/themes/themes/standard/org/jdownloader/images/logo/nzb.svg.license
./trunk/themes/themes/standard/org/jdownloader/images/speed.png.license
./trunk/themes/themes/flat/org/jdownloader/images/icons8.license
./trunk/ressourcen/libs/sqljet.jar.info
./trunk/ressourcen/libs/jna.jar.info
./trunk/ressourcen/libs/svnkit.jar.info
./trunk/ressourcen/libs/UPNP/cling-support.jar.info
./trunk/ressourcen/libs/UPNP/seamless-xml.jar.info
./trunk/ressourcen/libs/UPNP/cling-core.jar.info
./trunk/ressourcen/libs/UPNP/seamless-util.jar.info
./trunk/ressourcen/libs/UPNP/seamless-http.jar.info
./trunk/ressourcen/libs/dbus/libdbus-java.jar.info
./trunk/ressourcen/libs/irclib.jar.info
./trunk/ressourcen/libs/laf/synthetica.license
./trunk/ressourcen/libs/laf/flatlaf.license
./trunk/ressourcen/libs/zip4j.jar.info
./trunk/ressourcen/libs/js.jar.info
./trunk/ressourcen/libs/jna_platform.jar.info
./trunk/ressourcen/libs/jsyntaxpane.jar.info
./trunk/ressourcen/libs/sevenzipjbindings.jar.info
./trunk/ressourcen/licenses/image4j.license
./trunk/ressourcen/licenses/apache2.license
./trunk/ressourcen/licenses/cobra.license
./trunk/ressourcen/licenses/icons8.license
./trunk/ressourcen/licenses/jdownloader.license
./trunk/ressourcen/licenses/rhino_js.license
./trunk/ressourcen/licenses/synthetica.license
./trunk/ressourcen/licenses/Base64.license
./trunk/ressourcen/licenses/MIT.license
./trunk/ressourcen/licenses/irclib.license
./trunk/ressourcen/licenses/miglayout.license
./trunk/ressourcen/licenses/XUI.license
./trunk/ressourcen/licenses/cling.license
./trunk/ressourcen/licenses/batik.license
./trunk/ressourcen/licenses/hqsql.license
./trunk/ressourcen/licenses/clink.license
./trunk/ressourcen/licenses/Jetbrains - intellij.license
./trunk/ressourcen/licenses/apache-sanselan.license
./trunk/ressourcen/licenses/proxyVole.license
./trunk/ressourcen/licenses/filters.license
./trunk/ressourcen/licenses/htmlcleaner.license
./trunk/ressourcen/tools/Windows/ffmpeg/i386/ffmpeg.info
./trunk/ressourcen/tools/Windows/ffmpeg/x64/ffmpeg.info
./trunk/ressourcen/tools/mac/ffmpeg_10.5.x-/ffprobe.info
./trunk/ressourcen/tools/mac/ffmpeg_10.5.x-/ffmpeg.info
./trunk/ressourcen/tools/mac/ffmpeg_10.10+/ffmpeg.info
./trunk/ressourcen/tools/mac/ffmpeg_10.6+/ffprobe.info
./trunk/ressourcen/tools/mac/ffmpeg_10.6+/ffmpeg.info
./trunk/ressourcen/tools/linux/ffmpeg/i386/ffmpeg.info
./trunk/ressourcen/tools/linux/ffmpeg/x64/ffmpeg.info
```
