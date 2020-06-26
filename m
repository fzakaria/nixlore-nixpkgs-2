From: "SoftwareApe" <SoftwareApe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with alternate compilers (Clang) on Ubuntu 18.04
Date: Fri, 26 Jun 2020 10:34:44 +0000
Message-ID: <91561.c650110483@nixpkgs.nixlore.dev>
In-Reply-To: <91561@nixpkgs.nixlore.dev>
References: <91561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91561#issuecomment-650110483
X-GitHub-Login: SoftwareApe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim You're probably right. However I'm not sure how to avoid that. Most of these are added by ROS.

Installing a compiler like clang with apt works out of the box. I thought however that using nix might be great so we can load the environment more easily, but it seems like it's harder.

```bash
/usr/include/vtk-6.3
/usr/include/freetype2
/usr/lib/x86_64-linux-gnu/openmpi/include/openmpi
/usr/lib/x86_64-linux-gnu/openmpi/include/openmpi/opal/mca/event/libevent2022/libevent
/usr/lib/x86_64-linux-gnu/openmpi/include/openmpi/opal/mca/event/libevent2022/libevent/include
/usr/lib/x86_64-linux-gnu/openmpi/include
/usr/include/python2.7
/usr/include/x86_64-linux-gnu
/usr/include/hdf5/openmpi
/usr/include/libxml2
/usr/include/jsoncpp
/usr/include/tcl
/opt/ros/melodic/include
/opt/ros/melodic/share/xmlrpcpp/cmake/../../../include/xmlrpcpp
/usr/include/eigen3
/usr/include/OGRE/Overlay
/usr/include/OGRE
/usr/include/pcl-1.8
/usr/include/ni
/usr/include/openni2
system /usr/include/x86_64-linux-gnu/qt5
system /usr/include/x86_64-linux-gnu/qt5/QtWidgets
system /usr/include/x86_64-linux-gnu/qt5/QtGui
system /usr/include/x86_64-linux-gnu/qt5/QtCore
system /usr/lib/x86_64-linux-gnu/qt5/mkspecs/linux-g++
```
