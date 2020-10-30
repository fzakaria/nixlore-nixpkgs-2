From: "jhartma" <jhartma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maestral-qt and others: qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
Date: Fri, 30 Oct 2020 15:11:50 +0000
Message-ID: <98067.c719610952@nixpkgs.nixlore.dev>
In-Reply-To: <98067@nixpkgs.nixlore.dev>
References: <98067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98067#issuecomment-719610952
X-GitHub-Login: jhartma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I get the same error when trying to open kmail
```bash
> kmail                    
QFactoryLoader::QFactoryLoader() checking directory path "/home/knut/.cargo/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/wrappers/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/home/knut/.nix-profile/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/etc/profiles/per-user/knut/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/var/nix/profiles/default/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/run/current-system/sw/lib/qt-5.15.0/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/0xv6fhh8r1d904vfvi3yx8jrza176adb-kmail-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/ayl817ks1y7z3skyc5szzpdilzqhlnzf-kdepim-addons-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/ramvizidaiwbxlbl4lwnzdjzpqd5qfzy-mailcommon-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/q68381n4p2hgb3lvlpnxrl84h75id5ny-messagelib-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/04yl5j6s9sjivqj39i3dgva5w4pwvch5-libksieve-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/m4nyijwy2ajmhx7wik9gc7dxnpdv12si-kmailtransport-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/wk1sv6ai7xd9sx10r2q4r7crf95nbn88-kmail-account-wizard-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/bi1v4i7qmk4c71cxhgr1q543hczfzp0r-pimcommon-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/safb36mzij04jqv789i6cs5dmpbbkwlw-libkdepim-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/9vy7akg1rbpz186kg2s4b7zlv9cz9f6p-kldap-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/lis9mygm4xh9dswzyma8axb93jy4vbib-akonadi-contacts-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/id007lcgjc0ibbzzsfykihbg0il51nd4-kpimtextedit-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/2j8zp11lpbhcx4gfzcx7igbhh2sqf4dh-akonadi-search-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/mll8w86k769as5ipmf4bdqc7ys9cv7xb-akonadi-mime-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/ijyly4vg3ihjcmi7k9i0fprcg1h8ibll-akonadi-20.08.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/0r7p8k1a54qii9cqm5q3kgwfph060fkg-frameworkintegration-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/dhlwk36kszf85nn8cjq218qqvv6lnbdw-kio-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/pq1s0mr03044apdv7fabfqbs31mhfm66-phonon-4.11.1/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/jbssk402yg4jq7wyg8qlscq5nhaszpf7-kxmlgui-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/vbilxgfh89j7dkljsksj65aiyy1x9wv7-ktextwidgets-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/gniz538sl3ckpbsad88f7215p10cm8nw-kcompletion-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/wcz27qm0w827zqkqmd9yizl27v9zxv68-sonnet-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/3fc073vgwbq9afzpbrif7dw0gmp828x3-kglobalaccel-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/lci4lkjd7i6ssarr5ha6c7c3iy0kw32l-kwindowsystem-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/3k61x09831872w5i5b7w352w9sxzs72w-kiconthemes-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/dlrlj9xrfyb0wqbkbwhjyqa5ai73fzdv-kitemviews-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/a1dbn9i2hjy1316p2w6nl135fvmb7z15-kconfigwidgets-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/k7ldjb0x1rsnmjdxq27sf3lavqma1h6y-kguiaddons-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/am39h00qdis4slxlba8qcmm01f2ccx57-ki18n-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/w4gwz69zlcffx9x3xvk5xj3lwdy9ayq9-kwidgetsaddons-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/487f8bwikqzmnvmg912idx5j76c3qm8s-kauth-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/yciwjjrq04qhqj0lpvvxbwssa0ynwzyi-qttools-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-egl.so"
Found metadata in lib /nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-generic.so"
Found metadata in lib /nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-generic.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland"
        ]
    },
    "archreq": 0,
    "className": "QWaylandIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-xcomposite-egl.so"
Found metadata in lib /nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-xcomposite-egl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-egl"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeEglPlatformIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland-xcomposite-egl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-xcomposite-glx.so"
Found metadata in lib /nix/store/v89aar7qdrjq5z5q8n34f2z53a4bji8m-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqwayland-xcomposite-glx.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-xcomposite-glx"
        ]
    },
    "archreq": 0,
    "className": "QWaylandXCompositeGlxPlatformIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland-xcomposite-glx")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/sqyr1s8g1y2l2q7n3xyi36zy2sxlj2w3-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/y66hwqinkdfl717l7yadbpl24h8p1br8-qtsvg-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqeglfs.so"
Found metadata in lib /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqeglfs.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "eglfs"
        ]
    },
    "archreq": 0,
    "className": "QEglFSIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("eglfs")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqlinuxfb.so"
Found metadata in lib /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqlinuxfb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "linuxfb"
        ]
    },
    "archreq": 0,
    "className": "QLinuxFbIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("linuxfb")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqminimal.so"
Found metadata in lib /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqminimal.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimal"
        ]
    },
    "archreq": 0,
    "className": "QMinimalIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("minimal")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqminimalegl.so"
Found metadata in lib /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqminimalegl.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "minimalegl"
        ]
    },
    "archreq": 0,
    "className": "QMinimalEglIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("minimalegl")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqoffscreen.so"
Found metadata in lib /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqoffscreen.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "offscreen"
        ]
    },
    "archreq": 0,
    "className": "QOffscreenIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("offscreen")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqvnc.so"
Found metadata in lib /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqvnc.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "vnc"
        ]
    },
    "archreq": 0,
    "className": "QVncIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("vnc")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so"
Found metadata in lib /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "archreq": 0,
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/g0vklqgqxwgczyviwc2dzz98kzl7y9c3-breeze-qt5-5.18.5-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/734frsxkvr5jf8wzx84w7ff5n1zqgax0-plasma-framework-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/zs43y8qkkd1fq6fpp6qddgj7dkjfvkg5-plasma-workspace-5.18.5/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/m4baz2m94ynk5x9qid1iw88h3v0682yv-qtlocation-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/az5n2g2pf7jlw11bgxlclbx41rwfswn7-libkscreen-5.18.5/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/2wrzvqjhkb5w5iar4iy8anx7i3xdd6d4-kwin-5.18.5-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/2wrzvqjhkb5w5iar4iy8anx7i3xdd6d4-kwin-5.18.5-bin/lib/qt-5.12.7/plugins/platforms/KWinQpaPlugin.so"
Found metadata in lib /nix/store/2wrzvqjhkb5w5iar4iy8anx7i3xdd6d4-kwin-5.18.5-bin/lib/qt-5.12.7/plugins/platforms/KWinQpaPlugin.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "wayland-org.kde.kwin.qpa"
        ]
    },
    "archreq": 0,
    "className": "KWinIntegrationPlugin",
    "debug": false,
    "version": 330752
}


Got keys from plugin meta data ("wayland-org.kde.kwin.qpa")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/cskg9akgv4b0ns7y75jm22c5m7dc9b57-qtvirtualkeyboard-5.12.7/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/7mys08iphs6319a0529lzgc15sb1wsiz-qtsensors-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/shslwdvbx9l9njxck4dkyzkyg80l6fgn-ktexteditor-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/wj0hqyrfscmj3ds881jzg5nryhvc5n6n-kscreenlocker-5.18.5/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/v9lbyq6grdaiwan8i52kj387h93rlpq1-kdelibs4support-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/3mizvrlgpp4wl6w0k7fzjnnsd1lbc71r-kemoticons-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/w266zrgfs7pqxchsrnliqx7mnl6ipa99-kplotting-5.73.0/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/k4da5h6zism43ffnlmb9q2r5fgyn38sv-baloo-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/jy0c3dk2f73sybg4bzsz8w0jffrsafx3-kidletime-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/g4ymybdrnp0zzl0yfij4f9798srl16wz-kfilemetadata-5.73.0-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/5bkkcxl6mcgvmn99zsikalvrb8sc3gdp-qtmultimedia-5.12.7-bin/lib/qt-5.12.7/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/0xv6fhh8r1d904vfvi3yx8jrza176adb-kmail-20.08.1/bin/platforms" ...
Cannot load library /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so: (/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/../../../../../1s343458k8v2nkid1fgy4185iv1c9vdv-qtbase-5.12.7/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so" : "Cannot load library /nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/libqxcb.so: (/nix/store/kfbb1vmmjfkwrgmfv04d3x5b179lz47h-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins/platforms/../../../../../1s343458k8v2nkid1fgy4185iv1c9vdv-qtbase-5.12.7/lib/libQt5XcbQpa.so.5: undefined symbol: _ZN22QWindowSystemInterface16handleMouseEventINS_15DefaultDeliveryEEEvP7QWindowmRK7QPointFS6_6QFlagsIN2Qt11MouseButtonEES9_N6QEvent4TypeES7_INS8_16KeyboardModifierEENS8_16MouseEventSourceE, version Qt_5_PRIVATE_API)"
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb, wayland-org.kde.kwin.qpa.

[1]    22758 abort (core dumped)  kmail
```
