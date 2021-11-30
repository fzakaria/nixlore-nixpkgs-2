From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive can't capture sound
Date: Tue, 30 Nov 2021 11:25:58 +0000
Message-ID: <148007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148007
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
kdenlive can't capture sound

### Steps To Reproduce
Steps to reproduce the behavior:
1. install kdenlive
2. run kdenlive
3. try capture sound

### Expected behavior
start audio recording
if i try use kdenlive-21.08.3-x86_64.appimage  it works

### Additional context
```
$ kdenlive --version
kdenlive 21.04.0

$ kdenlive
=== /// CANNOT ACCESS SPEECH DICTIONARIES FOLDER
No LADSPA plugins were found!

Check your LADSPA_PATH environment variable.
=================BUILDING PROFILE REPOSITORY

========================
Invalid metadata for "glsl.manager"
Failed to parse "glsl.manager"
Invalid metadata for "movit.convert"
Failed to parse "movit.convert"
Invalid metadata for "movit.crop"
Failed to parse "movit.crop"
Invalid metadata for "movit.resample"
Failed to parse "movit.resample"
Invalid metadata for "movit.resize"
Failed to parse "movit.resize"
Invalid metadata for "avcolour_space"
Failed to parse "avcolour_space"
Invalid metadata for "avcolor_space"
Failed to parse "avcolor_space"
Invalid metadata for "avdeinterlace"
Failed to parse "avdeinterlace"
Invalid metadata for "swscale"
Failed to parse "swscale"
Invalid metadata for "swresample"
Failed to parse "swresample"
Invalid metadata for "audiochannels"
Failed to parse "audiochannels"
Invalid metadata for "audioconvert"
Failed to parse "audioconvert"
Invalid metadata for "data_feed"
Failed to parse "data_feed"
Invalid metadata for "imageconvert"
Failed to parse "imageconvert"
Invalid metadata for "telecide"
Failed to parse "telecide"
Invalid title/identifier for "crop_detect"
Failed to parse "crop_detect"
Invalid metadata for "deinterlace"
Failed to parse "deinterlace"
Invalid metadata for "jack"
Failed to parse "jack"
Unknown asset "avfilter.acompressor"
Unknown asset "avfilter.aecho"
Unknown asset "avfilter.agate"
Unknown asset "avfilter.atadenoise"
Unknown asset "avfilter.bwdif"
Unknown asset "avfilter.deblock"
Unknown asset "avfilter.dedot"
Unknown asset "avfilter.deflate"
Unknown asset "avfilter.derain"
Unknown asset "avfilter.doubleweave"
Unknown asset "avfilter.field"
Unknown asset "avfilter.framestep"
Unknown asset "avfilter.fspp"
Unknown asset "avfilter.graphmonitor"
Unknown asset "avfilter.hqdn3d"
Unknown asset "avfilter.inflate"
Unknown asset "avfilter.lagfun"
Unknown asset "avfilter.random"
Unknown asset "avfilter.removegrain"
Unknown asset "avfilter.separatefields"
Unknown asset "avfilter.shuffleplanes"
Unknown asset "avfilter.sr"
Unknown asset "avfilter.tmix"
Unknown asset "avfilter.w3fdif"
Unknown asset "avfilter.weave"
Unknown asset "avfilter.yadif"
Unknown asset "frei0r.baltan"
Unknown asset "frei0r.bgsubtract0r"
Unknown asset "frei0r.bigsh0t_eq_mask"
Unknown asset "frei0r.bigsh0t_eq_to_rect"
Unknown asset "frei0r.bigsh0t_hemi_to_eq"
Unknown asset "frei0r.bigsh0t_rect_to_eq"
Unknown asset "frei0r.bigsh0t_stabilize_360"
Unknown asset "frei0r.bigsh0t_transform_360"
Unknown asset "frei0r.delay0r"
Unknown asset "frei0r.delaygrab"
Unknown asset "frei0r.facebl0r"
Unknown asset "frei0r.facedetect"
Unknown asset "frei0r.lightgraffiti"
Unknown asset "frei0r.lightgraffiti"
Unknown asset "frei0r.rgbparade"
Unknown asset "frei0r.scale0tilt"
Unknown asset "frei0r.tehRoxx0r"
Unknown asset "frei0r.vectorscope"
Unknown asset "movit.unsharp_mask"
Unknown asset "region"
Unknown asset "timewarp"
Unknown asset "opencv.tracker"
Unknown asset "opencv.tracker"
Unknown asset "typewriter"
kf.dbusaddons: Can not find 'kdeinit5' executable at  "/run/wrappers/bin:/home/smpl/.nix-profile/bin:/etc/profiles/per-user/smpl/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin" "/nix/store/m2gyvgsmsayxq4s3b2i9kp100py80iz5-kdenlive-21.04.0/bin, /nix/store/422l9m6fbzry53l0vr2f2nb03g7rhn3x-qtbase-5.15.2/bin"
kf.service.services: KServiceTypeTrader: serviceType "ThumbCreator" not found
kf.service.services: KServiceTypeTrader: serviceType "ThumbCreator" not found
QObject::disconnect: Unexpected nullptr parameter
qrc:/qml/timeline.qml:1868:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
kf.service.services: KServiceTypeTrader: serviceType "ThumbCreator" not found
kf.service.services: KServiceTypeTrader: serviceType "ThumbCreator" not found
start recording 2
QMediaRecorder::FormatError : Not compatible codecs and container format.
 !!!!!!!!!!!!!!!! ERROR : QMediarecorder - Capture failed
QMediaRecorder::FormatError : Not compatible codecs and container format.
 !!!!!!!!!!!!!!!! ERROR : QMediarecorder - Capture failed
Could not create a media muxer element: ""
QMediaRecorder::FormatError : Failed to build media capture pipeline.
 !!!!!!!!!!!!!!!! ERROR : QMediarecorder - Capture failed
pos:  0 out-offset:  0
```
most important on press capture
```
start recording 2
QMediaRecorder::FormatError : Not compatible codecs and container format.
 !!!!!!!!!!!!!!!! ERROR : QMediarecorder - Capture failed
QMediaRecorder::FormatError : Not compatible codecs and container format.
 !!!!!!!!!!!!!!!! ERROR : QMediarecorder - Capture failed
Could not create a media muxer element: ""
QMediaRecorder::FormatError : Failed to build media capture pipeline.
 !!!!!!!!!!!!!!!! ERROR : QMediarecorder - Capture failed
pos:  0 out-offset:  0
```
### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.4394.2553aee74fe (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4394.2553aee74fe, nixos-unstable-22.05pre334685.8a308775674"`
 - channels(smpl): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148007
