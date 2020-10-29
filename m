From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Thu, 29 Oct 2020 08:30:38 +0000
Message-ID: <101945.r519430212@nixpkgs.nixlore.dev>
In-Reply-To: <101945@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#pullrequestreview-519430212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building on darwin I get:

```
clang++ -stdlib=libc++ -o OSCAR.app/Contents/MacOS/OSCAR checkupdates.o common_gui.o cprogressbar.o daily.o exportcsv.o main.o mainwindow.o newprofile.o overview.o preferencesdialog.o reports.o sessionbar.o version.o gFlagsLine.o gFooBar.o gGraph.o gGraphView.o glcommon.o gLineChart.o gLineOverlay.o gSegmentChart.o gspacer.o gStatsLine.o gSummaryChart.o gXAxis.o gYAxis.o layer.o calcs.o common.o day.o event.o machine.o machine_loader.o preferences.o profiles.o schema.o session.o cms50_loader.o dreem_loader.o icon_loader.o intellipap_loader.o mseries_loader.o prs1_loader.o resmed_loader.o resmed_EDFinfo.o somnopose_loader.o viatom_loader.o zeo_loader.o zip.o miniz.o csv.o translation.o statistics.o oximeterimport.o deviceconnection.o xmlreplay.o serialoximeter.o md300w1_loader.o gSessionTimesChart.o gPressureChart.o logger.o machine_common.o weinmann_loader.o gdailysummary.o MinutesAtPressure.o journal.o progressdialog.o cms50f37_loader.o profileselector.o appsettings.o edfparser.o aboutdialog.o welcome.o qrc_Resources.o moc_checkupdates.o moc_daily.o moc_exportcsv.o moc_mainwindow.o moc_newprofile.o moc_overview.o moc_preferencesdialog.o moc_sessionbar.o moc_gGraph.o moc_gGraphView.o moc_machine_loader.o moc_cms50_loader.o moc_icon_loader.o moc_prs1_loader.o moc_resmed_loader.o moc_zip.o moc_statistics.o moc_oximeterimport.o moc_deviceconnection.o moc_serialoximeter.o moc_md300w1_loader.o moc_logger.o moc_progressdialog.o moc_cms50f37_loader.o moc_profileselector.o moc_aboutdialog.o moc_welcome.o moc_mytextbrowser.o   -lz /nix/store/nsk1zf0vf7mzz68may1vcw8jrvgpc4y9-qtbase-5.12.7/lib/libQt5PrintSupport.dylib /nix/store/nsk1zf0vf7mzz68may1vcw8jrvgpc4y9-qtbase-5.12.7/lib/libQt5OpenGL.dylib /nix/store/nsk1zf0vf7mzz68may1vcw8jrvgpc4y9-qtbase-5.12.7/lib/libQt5Widgets.dylib /nix/store/nsk1zf0vf7mzz68may1vcw8jrvgpc4y9-qtbase-5.12.7/lib/libQt5Gui.dylib /nix/store/nsk1zf0vf7mzz68may1vcw8jrvgpc4y9-qtbase-5.12.7/lib/libQt5Network.dylib /nix/store/nsk1zf0vf7mzz68may1vcw8jrvgpc4y9-qtbase-5.12.7/lib/libQt5Xml.dylib /nix/store/23c1aapqj8dmjav276c7bvj1s29i9zac-qtserialport-5.12.7/lib/libQt5SerialPort.dylib /nix/store/nsk1zf0vf7mzz68may1vcw8jrvgpc4y9-qtbase-5.12.7/lib/libQt5Core.dylib -framework OpenGL -framework AGL
make[1]: Leaving directory '/private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-OSCAR-1.2.0.drv-0/source/oscar'
installing
install: cannot stat 'oscar/OSCAR': No such file or directory
builder for '/nix/store/qx32zggysfgp2sz5nr3680f7pfb5400l-OSCAR-1.2.0.drv' failed with exit code 1
error: build of '/nix/store/qx32zggysfgp2sz5nr3680f7pfb5400l-OSCAR-1.2.0.drv' failed
```
