From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive: starting from application menu crashes
Date: Tue, 28 Mar 2023 22:32:27 +0000
Message-ID: <223649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223649
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I start kdenlive from the application menu (KDE plasma on X11), or krunner, it crashes on launch systematically.
Resetting configuration files does not help.
If I run it from terminal, it opens.
If I open a project from Dolphin, open with kdenlive, it also opens fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start kdenlive from application menu

### Expected behavior
kdenlive opens

### Logs

Fold/Unfold
```
29.03.2023 03:52:21:849	systemd	Started Kdenlive - Video Editor.
29.03.2023 03:52:22:229	plasmashell	Could not detect package type, probably default? App dir is "/nix/store/zrgfjwa1r4nqf8zhph00armv9aa4fic7-kdenlive-22.12.3/bin"
29.03.2023 03:52:22:292	plasmashell	No LADSPA plugins were found!
29.03.2023 03:52:22:292	plasmashell	Check your LADSPA_PATH environment variable.
29.03.2023 03:52:22:584	plasmashell	profilePath from KdenliveSetting::mltPath:  "/nix/store/r8jvr8y6wgpzaqnl5awqfnq89fl88clb-mlt-7.14.0/share/mlt-7/profiles"
29.03.2023 03:52:22:584	plasmashell	meltPath from KdenliveSetting::rendererPath:  "/nix/store/r8jvr8y6wgpzaqnl5awqfnq89fl88clb-mlt-7.14.0/bin/melt"
29.03.2023 03:52:22:593	plasmashell	Empty metadata for  "audiochannels"
29.03.2023 03:52:22:593	plasmashell	Empty metadata for  "audioconvert"
29.03.2023 03:52:22:594	plasmashell	Empty metadata for  "imageconvert"
29.03.2023 03:52:22:728	plasmashell	Empty metadata for  "avcolour_space"
29.03.2023 03:52:22:728	plasmashell	Empty metadata for  "avcolor_space"
29.03.2023 03:52:22:728	plasmashell	Empty metadata for  "avdeinterlace"
29.03.2023 03:52:22:728	plasmashell	Empty metadata for  "swscale"
29.03.2023 03:52:22:744	plasmashell	Empty metadata for  "swresample"
29.03.2023 03:52:22:747	plasmashell	Empty metadata for  "glsl.manager"
29.03.2023 03:52:22:747	plasmashell	Empty metadata for  "movit.convert"
29.03.2023 03:52:22:747	plasmashell	Empty metadata for  "movit.crop"
29.03.2023 03:52:22:748	plasmashell	Empty metadata for  "movit.resample"
29.03.2023 03:52:22:748	plasmashell	Empty metadata for  "movit.resize"
29.03.2023 03:52:22:749	plasmashell	Empty metadata for  "telecide"
29.03.2023 03:52:22:749	plasmashell	Empty metadata for  "deinterlace"
29.03.2023 03:52:22:755	plasmashell	plugin not available: "avfilter.acompressor"
29.03.2023 03:52:22:755	plasmashell	plugin not available: "avfilter.aecho"
29.03.2023 03:52:22:755	plasmashell	plugin not available: "avfilter.agate"
29.03.2023 03:52:22:757	plasmashell	plugin not available: "avfilter.atadenoise"
29.03.2023 03:52:22:758	plasmashell	plugin not available: "avfilter.bs2b"
29.03.2023 03:52:22:758	plasmashell	plugin not available: "avfilter.bwdif"
29.03.2023 03:52:22:761	plasmashell	plugin not available: "avfilter.deblock"
29.03.2023 03:52:22:761	plasmashell	plugin not available: "avfilter.dedot"
29.03.2023 03:52:22:761	plasmashell	plugin not available: "avfilter.deflate"
29.03.2023 03:52:22:762	plasmashell	plugin not available: "avfilter.derain"
29.03.2023 03:52:22:762	plasmashell	plugin not available: "avfilter.doubleweave"
29.03.2023 03:52:22:763	plasmashell	plugin not available: "avfilter.field"
29.03.2023 03:52:22:764	plasmashell	plugin not available: "avfilter.framestep"
29.03.2023 03:52:22:764	plasmashell	plugin not available: "avfilter.fspp"
29.03.2023 03:52:22:764	plasmashell	plugin not available: "avfilter.graphmonitor"
29.03.2023 03:52:22:765	plasmashell	plugin not available: "avfilter.hqdn3d"
29.03.2023 03:52:22:765	plasmashell	plugin not available: "avfilter.inflate"
29.03.2023 03:52:22:766	plasmashell	plugin not available: "avfilter.lagfun"
29.03.2023 03:52:22:766	plasmashell	plugin not available: "avfilter.loudnorm"
29.03.2023 03:52:22:766	plasmashell	plugin not available: "avfilter.mcdeint"
29.03.2023 03:52:22:767	plasmashell	plugin not available: "avfilter.random"
29.03.2023 03:52:22:768	plasmashell	plugin not available: "avfilter.removegrain"
29.03.2023 03:52:22:768	plasmashell	plugin not available: "avfilter.separatefields"
29.03.2023 03:52:22:769	plasmashell	plugin not available: "avfilter.shuffleplanes"
29.03.2023 03:52:22:769	plasmashell	plugin not available: "avfilter.sofalizer"
29.03.2023 03:52:22:769	plasmashell	plugin not available: "avfilter.sr"
29.03.2023 03:52:22:770	plasmashell	plugin not available: "avfilter.tmix"
29.03.2023 03:52:22:771	plasmashell	plugin not available: "avfilter.w3fdif"
29.03.2023 03:52:22:771	plasmashell	plugin not available: "avfilter.weave"
29.03.2023 03:52:22:771	plasmashell	plugin not available: "avfilter.yadif"
29.03.2023 03:52:22:774	plasmashell	plugin not available: "frei0r.baltan"
29.03.2023 03:52:22:774	plasmashell	plugin not available: "frei0r.bgsubtract0r"
29.03.2023 03:52:22:774	plasmashell	plugin not available: "frei0r.bigsh0t_eq_mask"
29.03.2023 03:52:22:775	plasmashell	plugin not available: "frei0r.bigsh0t_eq_to_rect"
29.03.2023 03:52:22:775	plasmashell	plugin not available: "frei0r.bigsh0t_eq_to_stereo"
29.03.2023 03:52:22:775	plasmashell	plugin not available: "frei0r.bigsh0t_hemi_to_eq"
29.03.2023 03:52:22:775	plasmashell	plugin not available: "frei0r.bigsh0t_rect_to_eq"
29.03.2023 03:52:22:775	plasmashell	plugin not available: "frei0r.bigsh0t_stabilize_360"
29.03.2023 03:52:22:775	plasmashell	plugin not available: "frei0r.bigsh0t_transform_360"
29.03.2023 03:52:22:777	plasmashell	plugin not available: "frei0r.delay0r"
29.03.2023 03:52:22:777	plasmashell	plugin not available: "frei0r.delaygrab"
29.03.2023 03:52:22:780	plasmashell	plugin not available: "frei0r.lightgraffiti"
29.03.2023 03:52:22:780	plasmashell	plugin not available: "frei0r.lightgraffiti"
29.03.2023 03:52:22:781	plasmashell	plugin not available: "frei0r.rgbparade"
29.03.2023 03:52:22:781	plasmashell	plugin not available: "frei0r.scale0tilt"
29.03.2023 03:52:22:783	plasmashell	plugin not available: "frei0r.tehRoxx0r"
29.03.2023 03:52:22:783	plasmashell	plugin not available: "frei0r.vectorscope"
29.03.2023 03:52:22:784	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:784	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:784	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:784	plasmashell	plugin not available: "ladspa.9354877"
29.03.2023 03:52:22:784	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:785	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:785	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:785	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:785	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:785	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:785	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:785	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:788	plasmashell	plugin not available: "movit.unsharp_mask"
29.03.2023 03:52:22:791	plasmashell	plugin not available: "timewarp"
29.03.2023 03:52:22:793	plasmashell	plugin not available: "avfilter.acompressor"
29.03.2023 03:52:22:794	plasmashell	plugin not available: "avfilter.aecho"
29.03.2023 03:52:22:794	plasmashell	plugin not available: "avfilter.agate"
29.03.2023 03:52:22:796	plasmashell	plugin not available: "avfilter.atadenoise"
29.03.2023 03:52:22:797	plasmashell	plugin not available: "avfilter.bs2b"
29.03.2023 03:52:22:797	plasmashell	plugin not available: "avfilter.bwdif"
29.03.2023 03:52:22:800	plasmashell	plugin not available: "avfilter.deblock"
29.03.2023 03:52:22:800	plasmashell	plugin not available: "avfilter.dedot"
29.03.2023 03:52:22:800	plasmashell	plugin not available: "avfilter.deflate"
29.03.2023 03:52:22:800	plasmashell	plugin not available: "avfilter.derain"
29.03.2023 03:52:22:800	plasmashell	plugin not available: "avfilter.doubleweave"
29.03.2023 03:52:22:803	plasmashell	plugin not available: "avfilter.field"
29.03.2023 03:52:22:803	plasmashell	plugin not available: "avfilter.framestep"
29.03.2023 03:52:22:803	plasmashell	plugin not available: "avfilter.fspp"
29.03.2023 03:52:22:803	plasmashell	plugin not available: "avfilter.graphmonitor"
29.03.2023 03:52:22:804	plasmashell	plugin not available: "avfilter.hqdn3d"
29.03.2023 03:52:22:804	plasmashell	plugin not available: "avfilter.inflate"
29.03.2023 03:52:22:805	plasmashell	plugin not available: "avfilter.lagfun"
29.03.2023 03:52:22:805	plasmashell	plugin not available: "avfilter.loudnorm"
29.03.2023 03:52:22:806	plasmashell	plugin not available: "avfilter.mcdeint"
29.03.2023 03:52:22:807	plasmashell	plugin not available: "avfilter.random"
29.03.2023 03:52:22:807	plasmashell	plugin not available: "avfilter.removegrain"
29.03.2023 03:52:22:807	plasmashell	plugin not available: "avfilter.separatefields"
29.03.2023 03:52:22:807	plasmashell	plugin not available: "avfilter.shuffleplanes"
29.03.2023 03:52:22:808	plasmashell	plugin not available: "avfilter.sofalizer"
29.03.2023 03:52:22:808	plasmashell	plugin not available: "avfilter.sr"
29.03.2023 03:52:22:809	plasmashell	plugin not available: "avfilter.tmix"
29.03.2023 03:52:22:809	plasmashell	plugin not available: "avfilter.w3fdif"
29.03.2023 03:52:22:810	plasmashell	plugin not available: "avfilter.weave"
29.03.2023 03:52:22:810	plasmashell	plugin not available: "avfilter.yadif"
29.03.2023 03:52:22:812	plasmashell	plugin not available: "frei0r.baltan"
29.03.2023 03:52:22:813	plasmashell	plugin not available: "frei0r.bgsubtract0r"
29.03.2023 03:52:22:813	plasmashell	plugin not available: "frei0r.bigsh0t_eq_mask"
29.03.2023 03:52:22:813	plasmashell	plugin not available: "frei0r.bigsh0t_eq_to_rect"
29.03.2023 03:52:22:813	plasmashell	plugin not available: "frei0r.bigsh0t_eq_to_stereo"
29.03.2023 03:52:22:813	plasmashell	plugin not available: "frei0r.bigsh0t_hemi_to_eq"
29.03.2023 03:52:22:813	plasmashell	plugin not available: "frei0r.bigsh0t_rect_to_eq"
29.03.2023 03:52:22:814	plasmashell	plugin not available: "frei0r.bigsh0t_stabilize_360"
29.03.2023 03:52:22:814	plasmashell	plugin not available: "frei0r.bigsh0t_transform_360"
29.03.2023 03:52:22:815	plasmashell	plugin not available: "frei0r.delay0r"
29.03.2023 03:52:22:815	plasmashell	plugin not available: "frei0r.delaygrab"
29.03.2023 03:52:22:818	plasmashell	plugin not available: "frei0r.lightgraffiti"
29.03.2023 03:52:22:818	plasmashell	plugin not available: "frei0r.lightgraffiti"
29.03.2023 03:52:22:819	plasmashell	plugin not available: "frei0r.rgbparade"
29.03.2023 03:52:22:819	plasmashell	plugin not available: "frei0r.scale0tilt"
29.03.2023 03:52:22:821	plasmashell	plugin not available: "frei0r.tehRoxx0r"
29.03.2023 03:52:22:821	plasmashell	plugin not available: "frei0r.vectorscope"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa.9354877"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:822	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:823	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:823	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:823	plasmashell	plugin not available: "ladspa"
29.03.2023 03:52:22:825	plasmashell	plugin not available: "movit.unsharp_mask"
29.03.2023 03:52:22:827	plasmashell	plugin not available: "timewarp"
29.03.2023 03:52:22:883	plasmashell	plugin not available: "region"
29.03.2023 03:52:22:886	plasmashell	plugin not available: "region"
29.03.2023 03:52:22:936	plasmashell	=== /// CANNOT ACCESS SPEECH DICTIONARIES FOLDER
29.03.2023 03:52:23:101	plasmashell	qrc:/qml/kdenliveclipmonitor.qml:526:13: Type TextField unavailable
29.03.2023 03:52:23:101	plasmashell	                 TextField {
29.03.2023 03:52:23:101	plasmashell	                 ^
29.03.2023 03:52:23:101	plasmashell	file:///nix/store/v195sqyskwdm4y3csmrasq1ldkcb003z-qqc2-desktop-style-5.104.0-bin/lib/qt-5.15.8/qml/QtQuick/Controls.2/org.kde.desktop/TextField.qml: Type TextFieldContextMenu unavailable
29.03.2023 03:52:23:101	plasmashell	file:///nix/store/v195sqyskwdm4y3csmrasq1ldkcb003z-qqc2-desktop-style-5.104.0-bin/lib/qt-5.15.8/qml/QtQuick/Controls.2/org.kde.desktop/private/TextFieldContextMenu.qml:131:17: Type Action unavailable
29.03.2023 03:52:23:101	plasmashell	             action: Action {
29.03.2023 03:52:23:101	plasmashell	                     ^
29.03.2023 03:52:23:101	plasmashell	file:///nix/store/npy9bickfm381gbf987ikghyzpxsc4zv-qtquickcontrols2-5.15.8-bin/lib/qt-5.15.8/qml/QtQuick/Controls.2/qmldir: plugin cannot be loaded for module "QtQuick.Controls": Cannot install type 'VerticalHeaderView' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'HorizontalHeaderView' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install element 'SplitHandle' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'SplitView' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install element 'Overlay' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'MenuBarItem' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'MenuBar' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'ActionGroup' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'Action' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'ScrollView' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'DelayButton' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'ToolSeparator' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'RoundButton' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'MenuSeparator' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:101	plasmashell	<Unknown File>: Cannot install type 'DialogButtonBox' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'Dialog' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'Tumbler' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'ToolTip' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'ToolButton' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'ToolBar' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'TextField' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'TextArea' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'TabButton' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'TabBar' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'SwitchDelegate' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'Switch' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'SwipeView' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'SwipeDelegate' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'StackView' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'SpinBox' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'Slider' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'ScrollIndicator' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'ScrollBar' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'RangeSlider' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:102	plasmashell	<Unknown File>: Cannot install type 'RadioDelegate' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	kernel	.kdenlive-wrapp[193570]: segfault at 8 ip 00007fd284502127 sp 00007ffc8216fb30 error 4 in libQt5Core.so.5.15.8[7fd284297000+316000] likely on CPU 9 (core 3, socket 0)
29.03.2023 03:52:23:103	kernel	Code: 48 8b 7f 08 48 8b 30 e8 57 33 ff ff eb 9a 90 0f 1f 40 00 41 57 41 56 41 55 41 54 49 89 d4 55 48 89 f5 53 48 89 fb 48 83 ec 58 <4c> 8b 77 08 64 48 8b 04 25 28 00 00 00 48 89 44 24 48 31 c0 48 8b
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'RadioButton' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'ProgressBar' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Popup' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Pane' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'PageIndicator' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Page' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'MenuItem' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Menu' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Label' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'ItemDelegate' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'GroupBox' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Frame' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Drawer' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Dial' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Control' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'Container' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'ComboBox' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'CheckDelegate' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'CheckBox' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:103	plasmashell	<Unknown File>: Cannot install type 'ButtonGroup' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:104	plasmashell	<Unknown File>: Cannot install type 'Button' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:104	plasmashell	<Unknown File>: Cannot install type 'BusyIndicator' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:104	plasmashell	<Unknown File>: Cannot install type 'ApplicationWindow' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:104	plasmashell	<Unknown File>: Cannot install type 'AbstractButton' into protected module 'QtQuick.Controls' version '2'
29.03.2023 03:52:23:149	systemd	Started Process Core Dump (PID 193608/UID 0).
29.03.2023 03:52:24:049	systemd-coredump	Process 193570 (.kdenlive-wrapp) of user 1000 dumped core.

Module libqmlplugin.so without build-id.
Module libqqc2desktopstyleplugin.so without build-id.
Module libKirigamiPlugin.so without build-id.
Module libqquicklayoutsplugin.so without build-id.
Module libqtquicktemplates2plugin.so without build-id.
Module libQt5QmlWorkerScript.so.5 without build-id.
Module libqtquick2plugin.so without build-id.
Module libwindowplugin.so without build-id.
Module libqtquickcontrols2plugin.so without build-id.
Module libqtquickcontrols2plugin.so without build-id.
Module libEGL.so.1 without build-id.
Module libQt5OpenGL.so.5 without build-id.
Module libgstallocators-1.0.so.0 without build-id.
Module libgstgl-1.0.so.0 without build-id.
Module libQt5MultimediaWidgets.so.5 without build-id.
Module libQt5MultimediaGstTools.so.5 without build-id.
Module libgstmediacapture.so without build-id.
Module libmltkdenlive.so without build-id.
Module libmltopencv.so without build-id.
Module libmltplus.so without build-id.
Module libmltxine.so without build-id.
Module libmltplusgpl.so without build-id.
Module libepoxy.so.0 without build-id.
Module libmovit.so.8 without build-id.
Module libOpenGL.so.0 without build-id.
Module libmltmovit.so without build-id.
Module libmltdecklink.so without build-id.
Module libSDL-1.2.so.0 without build-id.
Module libmltsdl.so without build-id.
Module libmltoldfilm.so without build-id.
Module libmltxml.so without build-id.
Module librubberband.so.2 without build-id.
Module libmltrubberband.so without build-id.
Module libvidstab.so.1.2 without build-id.
Module libmltvidstab.so without build-id.
Module libfftw3.so.3 without build-id.
Module libmltqt.so without build-id.
Module libXss.so.1 without build-id.
Module libXrandr.so.2 without build-id.
Module libXi.so.6 without build-id.
Module libfribidi.so.0 without build-id.
Module libSDL2-2.0.so.0 without build-id.
Module libzimg.so.2 without build-id.
Module libass.so.9 without build-id.
Module libpostproc.so.56 without build-id.
Module libswresample.so.4 without build-id.
Module libavdevice.so.59 without build-id.
Module libavfilter.so.8 without build-id.
Module libavcodec.so.59 without build-id.
Module libavutil.so.57 without build-id.
Module libswscale.so.6 without build-id.
Module libavformat.so.59 without build-id.
Module libmltavformat.so without build-id.
Module libwavpack.so.1 without build-id.
Module libopusfile.so.0 without build-id.
Module libmad.so.0 without build-id.
Module libao.so.4 without build-id.
Module libltdl.so.7 without build-id.
Module libmagic.so.1 without build-id.
Module libsox.so.3 without build-id.
Module libmltsox.so without build-id.
Module libquadmath.so.0 without build-id.
Module libgmp.so.10 without build-id.
Module libhogweed.so.6 without build-id.
Module libnettle.so.8 without build-id.
Module libtasn1.so.6 without build-id.
Module libunistring.so.5 without build-id.
Module libidn2.so.0 without build-id.
Module libp11-kit.so.0 without build-id.
Module libsoxr.so.0 without build-id.
Module libgfortran.so.5 without build-id.
Module libdeflate.so.0 without build-id.
Module libsharpyuv.so.0 without build-id.
Module libvdpau.so.1 without build-id.
Module libva-drm.so.2 without build-id.
Module libssh.so.4 without build-id.
Module libsrt.so.1.5 without build-id.
Module libgnutls.so.30 without build-id.
Module libva.so.2 without build-id.
Module libxvidcore.so.4 without build-id.
Module libx264.so.163 without build-id.
Module libtheoradec.so.1 without build-id.
Module libtheoraenc.so.1 without build-id.
Module libspeex.so.1 without build-id.
Module libmp3lame.so.0 without build-id.
Module libvpx.so.8 without build-id.
Module libswresample.so.3 without build-id.
Module liborc-0.4.so.0 without build-id.
Module libgsttag-1.0.so.0 without build-id.
Module libunwind.so.8 without build-id.
Module libopenblas.so.0 without build-id.
Module libOpenCL.so.1 without build-id.
Module libprotobuf.so.32 without build-id.
Module libopenjp2.so.7 without build-id.
Module libtiff.so.6 without build-id.
Module libwebp.so.7 without build-id.
Module libswscale.so.5 without build-id.
Module libavutil.so.56 without build-id.
Module libavformat.so.58 without build-id.
Module libavcodec.so.58 without build-id.
Module libgstaudio-1.0.so.0 without build-id.
Module libgstriff-1.0.so.0 without build-id.
Module libgstbase-1.0.so.0 without build-id.
Module libhdf5.so.310 without build-id.
Module libgstvideo-1.0.so.0 without build-id.
Module libgstpbutils-1.0.so.0 without build-id.
Module libgstapp-1.0.so.0 without build-id.
Module libgstreamer-1.0.so.0 without build-id.
Module libopencv_core.so.407 without build-id.
Module libopencv_imgproc.so.407 without build-id.
Module libopencv_photo.so.407 without build-id.
Module libopencv_flann.so.407 without build-id.
Module libopencv_features2d.so.407 without build-id.
Module libopencv_dnn.so.407 without build-id.
Module libopencv_calib3d.so.407 without build-id.
Module libopencv_objdetect.so.407 without build-id.
Module libopencv_imgcodecs.so.407 without build-id.
Module libopencv_videoio.so.407 without build-id.
Module libopencv_video.so.407 without build-id.
Module libopencv_ximgproc.so.407 without build-id.
Module libopencv_optflow.so.407 without build-id.
Module libopencv_phase_unwrapping.so.407 without build-id.
Module libopencv_ml.so.407 without build-id.
Module libopencv_text.so.407 without build-id.
Module libopencv_plot.so.407 without build-id.
Module libopencv_datasets.so.407 without build-id.
Module libopencv_highgui.so.407 without build-id.
Module libopencv_shape.so.407 without build-id.
Module libopencv_xphoto.so.407 without build-id.
Module libopencv_xobjdetect.so.407 without build-id.
Module libopencv_xfeatures2d.so.407 without build-id.
Module libopencv_wechat_qrcode.so.407 without build-id.
Module libopencv_videostab.so.407 without build-id.
Module libopencv_tracking.so.407 without build-id.
Module libopencv_surface_matching.so.407 without build-id.
Module libopencv_superres.so.407 without build-id.
Module libopencv_structured_light.so.407 without build-id.
Module libopencv_stereo.so.407 without build-id.
Module libopencv_saliency.so.407 without build-id.
Module libopencv_rgbd.so.407 without build-id.
Module libopencv_reg.so.407 without build-id.
Module libopencv_rapid.so.407 without build-id.
Module libopencv_quality.so.407 without build-id.
Module libopencv_mcc.so.407 without build-id.
Module libopencv_line_descriptor.so.407 without build-id.
Module libopencv_intensity_transform.so.407 without build-id.
Module libopencv_img_hash.so.407 without build-id.
Module libopencv_hfs.so.407 without build-id.
Module libopencv_hdf.so.407 without build-id.
Module libopencv_fuzzy.so.407 without build-id.
Module libopencv_face.so.407 without build-id.
Module libopencv_dpm.so.407 without build-id.
Module libopencv_dnn_superres.so.407 without build-id.
Module libopencv_dnn_objdetect.so.407 without build-id.
Module libopencv_ccalib.so.407 without build-id.
Module libopencv_bioinspired.so.407 without build-id.
Module libopencv_bgsegm.so.407 without build-id.
Module libopencv_barcode.so.407 without build-id.
Module libopencv_aruco.so.407 without build-id.
Module libopencv_alphamat.so.407 without build-id.
Module libopencv_stitching.so.407 without build-id.
Module libopencv_gapi.so.407 without build-id.
Module facebl0r.so without build-id.
Module libmltfrei0r.so without build-id.
Module libpulse-simple.so.0 without build-id.
Module libasound.so.2 without build-id.
Module libmltrtaudio.so without build-id.
Module libmltcore.so without build-id.
Module libsamplerate.so.0 without build-id.
Module libmltresample.so without build-id.
Module libvorbisfile.so.3 without build-id.
Module libmltvorbis.so without build-id.
Module libcelt0.so.2 without build-id.
Module libjack.so.0 without build-id.
Module libmltjackrack.so without build-id.
Module libmltnormalize.so without build-id.
Module libqpdf.so without build-id.
Module libqsvg.so without build-id.
Module libqjpeg.so without build-id.
Module libqico.so without build-id.
Module libqgif.so without build-id.
Module kimg_xcf.so without build-id.
Module kimg_tga.so without build-id.
Module kimg_rgb.so without build-id.
Module liblcms2.so.2 without build-id.
Module libraw.so.23 without build-id.
Module kimg_raw.so without build-id.
Module kimg_ras.so without build-id.
Module kimg_psd.so without build-id.
Module kimg_pic.so without build-id.
Module kimg_pcx.so without build-id.
Module kimg_ora.so without build-id.
Module kimg_kra.so without build-id.
Module libjxl_threads.so.0.8 without build-id.
Module kimg_jxl.so without build-id.
Module libnuma.so.1 without build-id.
Module librav1e.so.0 without build-id.
Module libx265.so.199 without build-id.
Module libde265.so.0 without build-id.
Module libheif.so.1 without build-id.
Module kimg_heif.so without build-id.
Module kimg_hdr.so without build-id.
Module libIexMath-2_5.so.25 without build-id.
Module libIlmThread-2_5.so.25 without build-id.
Module libImath-2_5.so.25 without build-id.
Module libIex-2_5.so.25 without build-id.
Module libHalf-2_5.so.25 without build-id.
Module libIlmImf-2_5.so.26 without build-id.
Module kimg_exr.so without build-id.
Module kimg_eps.so without build-id.
Module libbrotlienc.so.1 without build-id.
Module libyuv.so without build-id.
Module libjxl.so.0.8 without build-id.
Module libvmaf.so.1 without build-id.
Module libaom.so.3 without build-id.
Module libdav1d.so.6 without build-id.
Module libavif.so.15 without build-id.
Module kimg_avif.so without build-id.
Module kimg_ani.so without build-id.
Module libgomp.so.1 without build-id.
Module libKF5Style.so.5 without build-id.
Module libbreezecommon5.so.5 without build-id.
Module libKF5Kirigami2.so.5 without build-id.
Module breeze.so without build-id.
Module libxml2.so.2 without build-id.
Module libncursesw.so.6 without build-id.
Module libdrm_nouveau.so.2 without build-id.
Module libdrm_amdgpu.so.1 without build-id.
Module libelf.so.0 without build-id.
Module libdrm_radeon.so.1 without build-id.
Module libxcb-present.so.0 without build-id.
Module libxcb-dri3.so.0 without build-id.
Module libxshmfence.so.1 without build-id.
Module libXxf86vm.so.1 without build-id.
Module libxcb-dri2.so.0 without build-id.
Module libdrm.so.2 without build-id.
Module libxcb-glx.so.0 without build-id.
Module libqxcb-glx-integration.so without build-id.
Module libcomposeplatforminputcontextplugin.so without build-id.
Module KDEPlasmaPlatformTheme.so without build-id.
Module libXrender.so.1 without build-id.
Module libXcursor.so.1 without build-id.
Module libxcb-util.so.1 without build-id.
Module libxkbcommon-x11.so.0 without build-id.
Module libICE.so.6 without build-id.
Module libSM.so.6 without build-id.
Module libxcb-xinput.so.0 without build-id.
Module libxcb-xkb.so.1 without build-id.
Module libxcb-xinerama.so.0 without build-id.
Module libxcb-xfixes.so.0 without build-id.
Module libxcb-sync.so.1 without build-id.
Module libxcb-shape.so.0 without build-id.
Module libxcb-render.so.0 without build-id.
Module libxcb-render-util.so.0 without build-id.
Module libxcb-randr.so.0 without build-id.
Module libxcb-shm.so.0 without build-id.
Module libxcb-image.so.0 without build-id.
Module libxcb-icccm.so.4 without build-id.
Module libX11-xcb.so.1 without build-id.
Module libQt5XcbQpa.so.5 without build-id.
Module libqxcb.so without build-id.
Module libogg.so.0 without build-id.
Module libopus.so.0 without build-id.
Module libvorbisenc.so.2 without build-id.
Module libvorbis.so.0 without build-id.
Module libFLAC.so.12 without build-id.
Module libbrotlicommon.so.1 without build-id.
Module libsndfile.so.1 without build-id.
Module libexpat.so.1 without build-id.
Module libbrotlidec.so.1 without build-id.
Module libjpeg.so.62 without build-id.
Module libkeyutils.so.1 without build-id.
Module libkrb5support.so.0 without build-id.
Module libcom_err.so.3 without build-id.
Module libk5crypto.so.3 without build-id.
Module libkrb5.so.3 without build-id.
Module libgraphite2.so.3 without build-id.
Module libsystemd.so.0 without build-id.
Module libpcre2-8.so.0 without build-id.
Module libpulsecommon-16.1.so without build-id.
Module libGLdispatch.so.0 without build-id.
Module libXext.so.6 without build-id.
Module libGLX.so.0 without build-id.
Module libffi.so.8 without build-id.
Module libxkbcommon.so.0 without build-id.
Module libfreetype.so.6 without build-id.
Module libfontconfig.so.1 without build-id.
Module libXdmcp.so.6 without build-id.
Module libXau.so.6 without build-id.
Module libcap.so.2 without build-id.
Module libv4lconvert.so.0 without build-id.
Module libpcre2-16.so.0 without build-id.
Module libicudata.so.72 without build-id.
Module libicuuc.so.72 without build-id.
Module libicui18n.so.72 without build-id.
Module libgssapi_krb5.so.2 without build-id.
Module libharfbuzz.so.0 without build-id.
Module libpng16.so.16 without build-id.
Module libdbus-1.so.3 without build-id.
Module libpulse.so.0 without build-id.
Module libpulse-mainloop-glib.so.0 without build-id.
Module libQt5QuickTemplates2.so.5 without build-id.
Module libGL.so.1 without build-id.
Module libzstd.so.1 without build-id.
Module libz.so.1 without build-id.
Module liblzma.so.5 without build-id.
Module libbz2.so.1 without build-id.
Module libKF5Syndication.so.5 without build-id.
Module libQt5WaylandClient.so.5 without build-id.
Module libKF5SonnetCore.so.5 without build-id.
Module libQt5PrintSupport.so.5 without build-id.
Module libKF5GlobalAccel.so.5 without build-id.
Module libxcb-keysyms.so.1 without build-id.
Module libXfixes.so.3 without build-id.
Module libxcb.so.1 without build-id.
Module libudev.so.1 without build-id.
Module libattr.so.1 without build-id.
Module libacl.so.1 without build-id.
Module libdbusmenu-qt5.so.2 without build-id.
Module libQt5X11Extras.so.5 without build-id.
Module libphonon4qt5.so.4 without build-id.
Module libgcc_s.so.1 without build-id.
Module libstdc++.so.6 without build-id.
Module libv4l2.so.0 without build-id.
Module libQt5Core.so.5 without build-id.
Module libQt5Network.so.5 without build-id.
Module libQt5Qml.so.5 without build-id.
Module libKF5I18n.so.5 without build-id.
Module libQt5Gui.so.5 without build-id.
Module libQt5Widgets.so.5 without build-id.
Module libQt5DBus.so.5 without build-id.
Module libKF5ConfigCore.so.5 without build-id.
Module libKF5CoreAddons.so.5 without build-id.
Module libKF5Purpose.so.5 without build-id.
Module libKF5PurposeWidgets.so.5 without build-id.
Module libKF5DBusAddons.so.5 without build-id.
Module libQt5NetworkAuth.so.5 without build-id.
Module libQt5Multimedia.so.5 without build-id.
Module libQt5Concurrent.so.5 without build-id.
Module libQt5QmlModels.so.5 without build-id.
Module libQt5Quick.so.5 without build-id.
Module libQt5QuickWidgets.so.5 without build-id.
Module libQt5QuickControls2.so.5 without build-id.
Module libQt5Svg.so.5 without build-id.
Module libKF5Attica.so.5 without build-id.
Module libKF5Archive.so.5 without build-id.
Module libKF5Package.so.5 without build-id.
Module libQt5Xml.so.5 without build-id.
Module libKF5NewStuffCore.so.5 without build-id.
Module libKF5ConfigGui.so.5 without build-id.
Module libKF5WidgetsAddons.so.5 without build-id.
Module libKF5Completion.so.5 without build-id.
Module libKF5ItemViews.so.5 without build-id.
Module libKF5Service.so.5 without build-id.
Module libKF5AuthCore.so.5 without build-id.
Module libKF5Auth.so.5 without build-id.
Module libKF5Codecs.so.5 without build-id.
Module libKF5GuiAddons.so.5 without build-id.
Module libKF5ConfigWidgets.so.5 without build-id.
Module libKF5IconThemes.so.5 without build-id.
Module libKF5SonnetUi.so.5 without build-id.
Module libKF5TextWidgets.so.5 without build-id.
Module libKF5XmlGui.so.5 without build-id.
Module libX11.so.6 without build-id.
Module libKF5WindowSystem.so.5 without build-id.
Module libKF5JobWidgets.so.5 without build-id.
Module libKF5Crash.so.5 without build-id.
Module libKF5KIOCore.so.5 without build-id.
Module libKF5KIOGui.so.5 without build-id.
Module libKF5Solid.so.5 without build-id.
Module libKF5KIOWidgets.so.5 without build-id.
Module libKF5NewStuff.so.5 without build-id.
Module libKF5NewStuffWidgets.so.5 without build-id.
Module libmlt++-7.so.7 without build-id.
Module libmlt-7.so.7 without build-id.
Module libKF5FileMetaData.so.3 without build-id.
Module libKF5Declarative.so.5 without build-id.
Module libKF5Notifications.so.5 without build-id.
Module libKF5NotifyConfig.so.5 without build-id.
Module libKF5Bookmarks.so.5 without build-id.
Module libKF5KIOFileWidgets.so.5 without build-id.
Module .kdenlive-wrapped without build-id.
Stack trace of thread 193570:
#0  0x00007fd284502127 _ZN7QObject11setPropertyEPKcRK8QVariant (libQt5Core.so.5 + 0x302127)
#1  0x000000000081b54c _ZN10QmlManager8setSceneEN8Kdenlive9MonitorIdE16MonitorSceneType5QSized5QRectdi (.kdenlive-wrapped + 0x41b54c)
#2  0x00000000008012ad _ZN7Monitor12loadQmlSceneE16MonitorSceneTypeRK8QVariant (.kdenlive-wrapped + 0x4012ad)
#3  0x0000000000807321 _ZN7MonitorC2EN8Kdenlive9MonitorIdEP14MonitorManagerP7QWidget (.kdenlive-wrapped + 0x407321)
#4  0x0000000000ac4be9 _ZN10MainWindow4initERK7QString (.kdenlive-wrapped + 0x6c4be9)
#5  0x0000000000a8b8e1 _ZN4Core7initGUIEbRK7QStringRK4QUrlS2_ (.kdenlive-wrapped + 0x68b8e1)
#6  0x00000000004bbc2d main (.kdenlive-wrapped + 0xbbc2d)
#7  0x00007fd283a2924e __libc_start_call_main (libc.so.6 + 0x2924e)
#8  0x00007fd283a29309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
#9  0x00000000004bd595 _start (.kdenlive-wrapped + 0xbd595)

Stack trace of thread 193572:
#0  0x00007fd283b02759 __poll (libc.so.6 + 0x102759)
#1  0x00007fd284eb6d12 _xcb_conn_wait (libxcb.so.1 + 0xdd12)
#2  0x00007fd284eb8fea xcb_wait_for_event (libxcb.so.1 + 0xffea)
#3  0x00007fd27ff5f1f0 n/a (libQt5XcbQpa.so.5 + 0x691f0)
#4  0x00007fd2842d55fc n/a (libQt5Core.so.5 + 0xd55fc)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193575:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193576:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193573:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193581:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193585:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193587:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
#2  0x00007fd2842db49c _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb49c)
#3  0x00007fd2842d8a65 n/a (libQt5Core.so.5 + 0xd8a65)
#4  0x00007fd2842d55fc n/a (libQt5Core.so.5 + 0xd55fc)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193578:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193579:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193607:
#0  0x00007fd283b02759 __poll (libc.so.6 + 0x102759)
#1  0x00007fd28369d80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
#2  0x00007fd28369d92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
#3  0x00007fd284523f66 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x323f66)
#4  0x00007fd2844c9fc3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9fc3)
#5  0x00007fd2842d4287 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd4287)
#6  0x00007fd284d2ffb5 n/a (libQt5Qml.so.5 + 0x32ffb5)
#7  0x00007fd2842d55fc n/a (libQt5Core.so.5 + 0xd55fc)
#8  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#9  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193571:
#0  0x00007fd283b02759 __poll (libc.so.6 + 0x102759)
#1  0x00007fd28369d80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
#2  0x00007fd28369d92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
#3  0x00007fd284523f66 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x323f66)
#4  0x00007fd2844c9fc3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9fc3)
#5  0x00007fd2842d4287 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd4287)
#6  0x00007fd285f024b7 n/a (libQt5DBus.so.5 + 0x194b7)
#7  0x00007fd2842d55fc n/a (libQt5Core.so.5 + 0xd55fc)
#8  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#9  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193586:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193574:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193580:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193577:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)

Stack trace of thread 193582:
#0  0x00007fd283a857d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
#1  0x00007fd283a88202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
#2  0x00007fd27cb0cd09 cnd_wait (iris_dri.so + 0x10cd09)
#3  0x00007fd27cabeb1b util_queue_thread_func (iris_dri.so + 0xbeb1b)
#4  0x00007fd27cb0cc47 impl_thrd_routine (iris_dri.so + 0x10cc47)
#5  0x00007fd283a88e86 start_thread (libc.so.6 + 0x88e86)
#6  0x00007fd283b0fd30 __clone3 (libc.so.6 + 0x10fd30)
ELF object binary architecture: AMD x86-64


```
### Notify maintainers

@turion

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre468444.4bb072f0a8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(aroun): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223649
