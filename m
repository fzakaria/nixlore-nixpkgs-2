From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed nixos-rebuild on WSL
Date: Wed, 14 Apr 2021 08:28:53 +0000
Message-ID: <119399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119399
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On my NixOS on WSL machine a nixos--rebuild using flakes with the latest nixos-unstable gives:
```
 nixos-rebuild switch                                          /mnt/c/Users/paki/Desktop/src/nixos 
warning: 'nix flake info' is a deprecated alias for 'nix flake metadata'                                                
building the system configuration...                                                                                    
error: builder for '/nix/store/100ky8rcla56cymaxyiqp2yx5y2idfxr-gst-plugins-base-1.16.3.drv' failed with exit code 1;          last 10 log lines:                                                                                                      
> Using 'PKG_CONFIG_PATH' from environment with value: '/nix/store/qy5z9gcld7dljm4i5hj3z8a9l6p37y81-python3-3.8.8/lib/pkgconfig:/nix/store/qs9c1qqn7w1z1rhkfql2331sw834bwyz-orc-0.4.29-dev/lib/pkgconfig:/nix/store/cajm8vsbc7726i955nbdz707ij62j9hz-glib-2.64.6-dev/lib/pkgconfig:/nix/store/0lw9cy84523dp7ljw6l6g818w5pdixlc-zlib-1.2.11-dev/lib/pkgconfig:/nix/store/r48bk8rym184gzr40v0kqcmrb2fx2b3k-libffi-3.3-dev/lib/pkgconfig:/nix/store/q7g3vkjsixbk3fnycgw45q07jndnj9gw-gobject-introspection-1.64.1-dev/lib/pkgconfig:/nix/store/h7j30530gb1mk8jzckgdn8zmsm4ya4hh-gtk-doc-1.32/share/pkgconfig:/nix/store/66h1732nzqvxlasiw2l2as0x692p84wb-wayland-1.18.0/lib/pkgconfig:/nix/store/gz2dng9m1drrv758v1wb4sy5g2cz7dyc-libtheora-1.1.1-dev/lib/pkgconfig:/nix/store/6q0bd7p8yrq7dzixr60xh9w5159i0w9g-libogg-1.3.4-dev/lib/pkgconfig:/nix/store/swadhsan9bkwmyyb8pfrhpzyskampy6x-libvorbis-1.3.7-dev/lib/pkgconfig:/nix/store/w4acv3x8g69ns7as901s8pfbs5lxcy7k-libopus-1.3.1-dev/lib/pkgconfig:/nix/store/l61mkz93xk5669c5sb9jpwmpadxw4sfi-iso-codes-4.5.0/share/pkgconfig:/nix/store/0z6y1qgais33xl348ls0jdc0i56p0yan-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/3rrv7h5gp4wf79w8b636djzg8kyffzlh-libjpeg-turbo-2.0.4-dev/lib/pkgconfig:/nix/store/0w8v68g3388qj37f3y5ccrcv6xl11m2w-tremor-unstable-2018-03-16-dev/lib/pkgconfig:/nix/store/3wk7hwkk91hs30xl5znpfhc6vzhhp5wk-libGL-1.3.2-dev/lib/pkgconfig:/nix/store/28rsidwr24ahjd51avf7bz5llqsagix2-libglvnd-1.3.2-dev/lib/pkgconfig:/nix/store/akz1anvq4iv3vhk3b48188hjkq684sab-libvisual-0.4.0/lib/pkgconfig:/nix/store/50mk67yp3gv08a1xbzjqycsi4xv33b66-alsa-lib-1.2.3-dev/lib/pkgconfig:/nix/store/2zx2azpfvvv2g12gygl4jgcxvjg7db7p-libXv-1.0.11-dev/lib/pkgconfig:/nix/store/5jhns8xkl1z9p456vqk9s18xqmdmwnhx-pango-1.45.5-dev/lib/pkgconfig:/nix/store/wgs0bip6yfa30grf0drbys19imzi05rv-cairo-1.16.0-dev/lib/pkgconfig:/nix/store/sbdp9s8l3586wykn81zm1ss0n2ik3ylk-fontconfig-2.13.92-dev/lib/pkgconfig:/nix/store/w44y4a1k06x86hg7pzfdma29b7m7nc5v-freetype-2.10.2-dev/lib/pkgconfig:/nix/store/nmqq1c8b9vcy65xlx4414dfzb0c9s9wp-bzip2-1.0.6.0.1-dev/lib/pkgconfig:/nix/store/rw7hl4xd60z9qq724klhrikdcyh00w17-expat-2.2.8-dev/lib/pkgconfig:/nix/store/2268kdkyj9vh2x1mr1mncgj2lbppj5s4-pixman-0.38.4/lib/pkgconfig:/nix/store/mnnn76mk6kc8zcv5ci0rwfq2fh2vqp2m-harfbuzz-2.7.1-dev/lib/pkgconfig:/nix/store/iyzlgqaynazscvh55grp66jybxa1y4bj-graphite2-1.3.14/lib/pkgconfig:/nix/store/cf9n8ncjw5aqh4fdb7qzb71ny7br5lmb-libXft-2.3.3-dev/lib/pkgconfig:/nix/store/hrkpj4nv9fsqzi2aaw1j738i9kxawr9m-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/7c88lvc25xf3anbhbf785656af4yq43b-xorgproto-2019.1/share/pkgconfig:/nix/store/9k4nm72mjq4wf26gpnqyskcr8q13gfc0-libX11-1.6.12-dev/lib/pkgconfig:/nix/store/m2x7gcf1hrs41iycy84vv5xn8r459acv-libxcb-1.13.1-dev/lib/pkgconfig:/nix/store/ndngxspqzbq70zz35i3hyjgc51p8ynpg-wayland-protocols-1.20/share/pkgconfig:/nix/store/bhhxcp4fpybrfjbs7n6ixsw8ap0rzk7r-gstreamer-1.16.3-dev/lib/pkgconfig:/nix/store/qy5z9gcld7dljm4i5hj3z8a9l6p37y81-python3-3.8.8/lib/pkgconfig:/nix/store/qs9c1qqn7w1z1rhkfql2331sw834bwyz-orc-0.4.29-dev/lib/pkgconfig:/nix/store/cajm8vsbc7726i955nbdz707ij62j9hz-glib-2.64.6-dev/lib/pkgconfig:/nix/store/0lw9cy84523dp7ljw6l6g818w5pdixlc-zlib-1.2.11-dev/lib/pkgconfig:/nix/store/r48bk8rym184gzr40v0kqcmrb2fx2b3k-libffi-3.3-dev/lib/pkgconfig:/nix/store/q7g3vkjsixbk3fnycgw45q07jndnj9gw-gobject-introspection-1.64.1-dev/lib/pkgconfig:/nix/store/h7j30530gb1mk8jzckgdn8zmsm4ya4hh-gtk-doc-1.32/share/pkgconfig:/nix/store/66h1732nzqvxlasiw2l2as0x692p84wb-wayland-1.18.0/lib/pkgconfig:/nix/store/gz2dng9m1drrv758v1wb4sy5g2cz7dyc-libtheora-1.1.1-dev/lib/pkgconfig:/nix/store/6q0bd7p8yrq7dzixr60xh9w5159i0w9g-libogg-1.3.4-dev/lib/pkgconfig:/nix/store/swadhsan9bkwmyyb8pfrhpzyskampy6x-libvorbis-1.3.7-dev/lib/pkgconfig:/nix/store/w4acv3x8g69ns7as901s8pfbs5lxcy7k-libopus-1.3.1-dev/lib/pkgconfig:/nix/store/l61mkz93xk5669c5sb9jpwmpadxw4sfi-iso-codes-4.5.0/share/pkgconfig:/nix/store/0z6y1qgais33xl348ls0jdc0i56p0yan-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/3rrv7h5gp4wf79w8b636djzg8kyffzlh-libjpeg-turbo-2.0.4-dev/lib/pkgconfig:/nix/store/0w8v68g3388qj37f3y5ccrcv6xl11m2w-tremor-unstable-2018-03-16-dev/lib/pkgconfig:/nix/store/3wk7hwkk91hs30xl5znpfhc6vzhhp5wk-libGL-1.3.2-dev/lib/pkgconfig:/nix/store/28rsidwr24ahjd51avf7bz5llqsagix2-libglvnd-1.3.2-dev/lib/pkgconfig:/nix/store/akz1anvq4iv3vhk3b48188hjkq684sab-libvisual-0.4.0/lib/pkgconfig:/nix/store/50mk67yp3gv08a1xbzjqycsi4xv33b66-alsa-lib-1.2.3-dev/lib/pkgconfig:/nix/store/2zx2azpfvvv2g12gygl4jgcxvjg7db7p-libXv-1.0.11-dev/lib/pkgconfig:/nix/store/5jhns8xkl1z9p456vqk9s18xqmdmwnhx-pango-1.45.5-dev/lib/pkgconfig:/nix/store/wgs0bip6yfa30grf0drbys19imzi05rv-cairo-1.16.0-dev/lib/pkgconfig:/nix/store/sbdp9s8l3586wykn81zm1ss0n2ik3ylk-fontconfig-2.13.92-dev/lib/pkgconfig:/nix/store/w44y4a1k06x86hg7pzfdma29b7m7nc5v-freetype-2.10.2-dev/lib/pkgconfig:/nix/store/nmqq1c8b9vcy65xlx4414dfzb0c9s9wp-bzip2-1.0.6.0.1-dev/lib/pkgconfig:/nix/store/rw7hl4xd60z9qq724klhrikdcyh00w17-expat-2.2.8-dev/lib/pkgconfig:/nix/store/2268kdkyj9vh2x1mr1mncgj2lbppj5s4-pixman-0.38.4/lib/pkgconfig:/nix/store/mnnn76mk6kc8zcv5ci0rwfq2fh2vqp2m-harfbuzz-2.7.1-dev/lib/pkgconfig:/nix/store/iyzlgqaynazscvh55grp66jybxa1y4bj-graphite2-1.3.14/lib/pkgconfig:/nix/store/cf9n8ncjw5aqh4fdb7qzb71ny7br5lmb-libXft-2.3.3-dev/lib/pkgconfig:/nix/store/hrkpj4nv9fsqzi2aaw1j738i9kxawr9m-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/7c88lvc25xf3anbhbf785656af4yq43b-xorgproto-2019.1/share/pkgconfig:/nix/store/9k4nm72mjq4wf26gpnqyskcr8q13gfc0-libX11-1.6.12-dev/lib/pkgconfig:/nix/store/m2x7gcf1hrs41iycy84vv5xn8r459acv-libxcb-1.13.1-dev/lib/pkgconfig:/nix/store/ndngxspqzbq70zz35i3hyjgc51p8ynpg-wayland-protocols-1.20/share/pkgconfig:/nix/store/bhhxcp4fpybrfjbs7n6ixsw8ap0rzk7r-gstreamer-1.16.3-dev/lib/pkgconfig'            
> Run-time dependency vorbisenc found: YES 1.3.7                                                                        
> Using 'PKG_CONFIG_PATH' from environment with value: '/nix/store/qy5z9gcld7dljm4i5hj3z8a9l6p37y81-python3-3.8.8/lib/pkgconfig:/nix/store/qs9c1qqn7w1z1rhkfql2331sw834bwyz-orc-0.4.29-dev/lib/pkgconfig:/nix/store/cajm8vsbc7726i955nbdz707ij62j9hz-glib-2.64.6-dev/lib/pkgconfig:/nix/store/0lw9cy84523dp7ljw6l6g818w5pdixlc-zlib-1.2.11-dev/lib/pkgconfig:/nix/store/r48bk8rym184gzr40v0kqcmrb2fx2b3k-libffi-3.3-dev/lib/pkgconfig:/nix/store/q7g3vkjsixbk3fnycgw45q07jndnj9gw-gobject-introspection-1.64.1-dev/lib/pkgconfig:/nix/store/h7j30530gb1mk8jzckgdn8zmsm4ya4hh-gtk-doc-1.32/share/pkgconfig:/nix/store/66h1732nzqvxlasiw2l2as0x692p84wb-wayland-1.18.0/lib/pkgconfig:/nix/store/gz2dng9m1drrv758v1wb4sy5g2cz7dyc-libtheora-1.1.1-dev/lib/pkgconfig:/nix/store/6q0bd7p8yrq7dzixr60xh9w5159i0w9g-libogg-1.3.4-dev/lib/pkgconfig:/nix/store/swadhsan9bkwmyyb8pfrhpzyskampy6x-libvorbis-1.3.7-dev/lib/pkgconfig:/nix/store/w4acv3x8g69ns7as901s8pfbs5lxcy7k-libopus-1.3.1-dev/lib/pkgconfig:/nix/store/l61mkz93xk5669c5sb9jpwmpadxw4sfi-iso-codes-4.5.0/share/pkgconfig:/nix/store/0z6y1qgais33xl348ls0jdc0i56p0yan-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/3rrv7h5gp4wf79w8b636djzg8kyffzlh-libjpeg-turbo-2.0.4-dev/lib/pkgconfig:/nix/store/0w8v68g3388qj37f3y5ccrcv6xl11m2w-tremor-unstable-2018-03-16-dev/lib/pkgconfig:/nix/store/3wk7hwkk91hs30xl5znpfhc6vzhhp5wk-libGL-1.3.2-dev/lib/pkgconfig:/nix/store/28rsidwr24ahjd51avf7bz5llqsagix2-libglvnd-1.3.2-dev/lib/pkgconfig:/nix/store/akz1anvq4iv3vhk3b48188hjkq684sab-libvisual-0.4.0/lib/pkgconfig:/nix/store/50mk67yp3gv08a1xbzjqycsi4xv33b66-alsa-lib-1.2.3-dev/lib/pkgconfig:/nix/store/2zx2azpfvvv2g12gygl4jgcxvjg7db7p-libXv-1.0.11-dev/lib/pkgconfig:/nix/store/5jhns8xkl1z9p456vqk9s18xqmdmwnhx-pango-1.45.5-dev/lib/pkgconfig:/nix/store/wgs0bip6yfa30grf0drbys19imzi05rv-cairo-1.16.0-dev/lib/pkgconfig:/nix/store/sbdp9s8l3586wykn81zm1ss0n2ik3ylk-fontconfig-2.13.92-dev/lib/pkgconfig:/nix/store/w44y4a1k06x86hg7pzfdma29b7m7nc5v-freetype-2.10.2-dev/lib/pkgconfig:/nix/store/nmqq1c8b9vcy65xlx4414dfzb0c9s9wp-bzip2-1.0.6.0.1-dev/lib/pkgconfig:/nix/store/rw7hl4xd60z9qq724klhrikdcyh00w17-expat-2.2.8-dev/lib/pkgconfig:/nix/store/2268kdkyj9vh2x1mr1mncgj2lbppj5s4-pixman-0.38.4/lib/pkgconfig:/nix/store/mnnn76mk6kc8zcv5ci0rwfq2fh2vqp2m-harfbuzz-2.7.1-dev/lib/pkgconfig:/nix/store/iyzlgqaynazscvh55grp66jybxa1y4bj-graphite2-1.3.14/lib/pkgconfig:/nix/store/cf9n8ncjw5aqh4fdb7qzb71ny7br5lmb-libXft-2.3.3-dev/lib/pkgconfig:/nix/store/hrkpj4nv9fsqzi2aaw1j738i9kxawr9m-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/7c88lvc25xf3anbhbf785656af4yq43b-xorgproto-2019.1/share/pkgconfig:/nix/store/9k4nm72mjq4wf26gpnqyskcr8q13gfc0-libX11-1.6.12-dev/lib/pkgconfig:/nix/store/m2x7gcf1hrs41iycy84vv5xn8r459acv-libxcb-1.13.1-dev/lib/pkgconfig:/nix/store/ndngxspqzbq70zz35i3hyjgc51p8ynpg-wayland-protocols-1.20/share/pkgconfig:/nix/store/bhhxcp4fpybrfjbs7n6ixsw8ap0rzk7r-gstreamer-1.16.3-dev/lib/pkgconfig:/nix/store/qy5z9gcld7dljm4i5hj3z8a9l6p37y81-python3-3.8.8/lib/pkgconfig:/nix/store/qs9c1qqn7w1z1rhkfql2331sw834bwyz-orc-0.4.29-dev/lib/pkgconfig:/nix/store/cajm8vsbc7726i955nbdz707ij62j9hz-glib-2.64.6-dev/lib/pkgconfig:/nix/store/0lw9cy84523dp7ljw6l6g818w5pdixlc-zlib-1.2.11-dev/lib/pkgconfig:/nix/store/r48bk8rym184gzr40v0kqcmrb2fx2b3k-libffi-3.3-dev/lib/pkgconfig:/nix/store/q7g3vkjsixbk3fnycgw45q07jndnj9gw-gobject-introspection-1.64.1-dev/lib/pkgconfig:/nix/store/h7j30530gb1mk8jzckgdn8zmsm4ya4hh-gtk-doc-1.32/share/pkgconfig:/nix/store/66h1732nzqvxlasiw2l2as0x692p84wb-wayland-1.18.0/lib/pkgconfig:/nix/store/gz2dng9m1drrv758v1wb4sy5g2cz7dyc-libtheora-1.1.1-dev/lib/pkgconfig:/nix/store/6q0bd7p8yrq7dzixr60xh9w5159i0w9g-libogg-1.3.4-dev/lib/pkgconfig:/nix/store/swadhsan9bkwmyyb8pfrhpzyskampy6x-libvorbis-1.3.7-dev/lib/pkgconfig:/nix/store/w4acv3x8g69ns7as901s8pfbs5lxcy7k-libopus-1.3.1-dev/lib/pkgconfig:/nix/store/l61mkz93xk5669c5sb9jpwmpadxw4sfi-iso-codes-4.5.0/share/pkgconfig:/nix/store/0z6y1qgais33xl348ls0jdc0i56p0yan-libpng-apng-1.6.37-dev/lib/pkgconfig:/nix/store/3rrv7h5gp4wf79w8b636djzg8kyffzlh-libjpeg-turbo-2.0.4-dev/lib/pkgconfig:/nix/store/0w8v68g3388qj37f3y5ccrcv6xl11m2w-tremor-unstable-2018-03-16-dev/lib/pkgconfig:/nix/store/3wk7hwkk91hs30xl5znpfhc6vzhhp5wk-libGL-1.3.2-dev/lib/pkgconfig:/nix/store/28rsidwr24ahjd51avf7bz5llqsagix2-libglvnd-1.3.2-dev/lib/pkgconfig:/nix/store/akz1anvq4iv3vhk3b48188hjkq684sab-libvisual-0.4.0/lib/pkgconfig:/nix/store/50mk67yp3gv08a1xbzjqycsi4xv33b66-alsa-lib-1.2.3-dev/lib/pkgconfig:/nix/store/2zx2azpfvvv2g12gygl4jgcxvjg7db7p-libXv-1.0.11-dev/lib/pkgconfig:/nix/store/5jhns8xkl1z9p456vqk9s18xqmdmwnhx-pango-1.45.5-dev/lib/pkgconfig:/nix/store/wgs0bip6yfa30grf0drbys19imzi05rv-cairo-1.16.0-dev/lib/pkgconfig:/nix/store/sbdp9s8l3586wykn81zm1ss0n2ik3ylk-fontconfig-2.13.92-dev/lib/pkgconfig:/nix/store/w44y4a1k06x86hg7pzfdma29b7m7nc5v-freetype-2.10.2-dev/lib/pkgconfig:/nix/store/nmqq1c8b9vcy65xlx4414dfzb0c9s9wp-bzip2-1.0.6.0.1-dev/lib/pkgconfig:/nix/store/rw7hl4xd60z9qq724klhrikdcyh00w17-expat-2.2.8-dev/lib/pkgconfig:/nix/store/2268kdkyj9vh2x1mr1mncgj2lbppj5s4-pixman-0.38.4/lib/pkgconfig:/nix/store/mnnn76mk6kc8zcv5ci0rwfq2fh2vqp2m-harfbuzz-2.7.1-dev/lib/pkgconfig:/nix/store/iyzlgqaynazscvh55grp66jybxa1y4bj-graphite2-1.3.14/lib/pkgconfig:/nix/store/cf9n8ncjw5aqh4fdb7qzb71ny7br5lmb-libXft-2.3.3-dev/lib/pkgconfig:/nix/store/hrkpj4nv9fsqzi2aaw1j738i9kxawr9m-libXrender-0.9.10-dev/lib/pkgconfig:/nix/store/7c88lvc25xf3anbhbf785656af4yq43b-xorgproto-2019.1/share/pkgconfig:/nix/store/9k4nm72mjq4wf26gpnqyskcr8q13gfc0-libX11-1.6.12-dev/lib/pkgconfig:/nix/store/m2x7gcf1hrs41iycy84vv5xn8r459acv-libxcb-1.13.1-dev/lib/pkgconfig:/nix/store/ndngxspqzbq70zz35i3hyjgc51p8ynpg-wayland-protocols-1.20/share/pkgconfig:/nix/store/bhhxcp4fpybrfjbs7n6ixsw8ap0rzk7r-gstreamer-1.16.3-dev/lib/pkgconfig'            
> Run-time dependency vorbisidec found: YES 1.2.1                                                                       

> Header <vorbis/codec.h> has symbol "vorbis_synthesis_restart" : YES                                                   
> Run-time dependency xext found: NO (tried pkgconfig)                                                                  
>                                                                                                                       
> sys/meson.build:4:2: ERROR: Dependency "xext" not found, tried pkgconfig                                              
>                                                                                                                       
> A full log can be found at /build/gst-plugins-base-1.16.3/build/meson-logs/meson-log.txt                              
For full logs, run 'nix log /nix/store/100ky8rcla56cymaxyiqp2yx5y2idfxr-gst-plugins-base-1.16.3.drv'.            
error: 1 dependencies of derivation '/nix/store/rh8ckx8i5pagz20zcchknf4hk1jsms93-libcanberra-
0.30.drv' failed to build  error: 1 dependencies of derivation '/nix/store/f3325p3mya2c3pskj0zx22jvcs3s7v4y-phonon-backend-gstreamer-4.10.0.drv' failed to build                                                                                                           error: 1 dependencies of derivation '/nix/store/z5l75pr5b3y2v4c40ff2fhxnsiljjdwc-pipewire-0.3.7.drv' failed to build    error: 1 dependencies of derivation '/nix/store/q1vlqjvgqpzlyn94p2hvpg9fna7pxwb3-qtmultimedia-5.15.2.drv' failed to build                                                                                                                       
error: 1 dependencies of derivation '/nix/store/whk3rb7jcfzrlzma4dya0bv7xl7c54l0-kfilemetadata-5.73.0.drv' failed to build                                                                                                                      
error: 1 dependencies of derivation '/nix/store/yfh6w0jvyfdf0rkqpyhfxnnrj3a1flak-kwin-5.18.5.drv' failed to build       
error (ignored): error: cannot unlink '/tmp/nix-build-libical-3.0.8.drv-1': Directory not empty                         
error: 1 dependencies of derivation '/nix/store/wpba8gjdfawshp590hv7ksnnp0mg2byl-plasma-desktop-5.18.5.drv' failed to build                                                                                                                     
error: 1 dependencies of derivation '/nix/store/kcq25vydf313f2672dz1bp42vvmw2vw2-qtlocation-5.15.2.drv' failed to build error: 1 dependencies of derivation '/nix/store/sz39ii5j35rywpvl5bl1392myr9v3y9n-system-path.drv' failed to build       error: 1 dependencies of 
derivation '/nix/store/06q2xz6ak50ad25zz6q1kaz8pbqpkyxi-xdg-desktop-portal-1.7.2.drv' failed to build                                                                                                                  
error: 1 dependencies of derivation '/nix/store/pdgmrj63040l9blrlaqlq39kq6b8x3m0-xdg-desktop-portal-kde-5.18.5.drv' failed to build                                                                                                             
error: 1 dependencies of derivation '/nix/store/5q8bq33y2xd61f2b4jli533cj119b3gk-nixos-system-nixos-20.09.20210412.cce26cd.drv' failed to build              
```
Worse it seems that the build of my plain Nixos system  (on which the WSL one is based) does not give me problems.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
                                                                                                                     - system: `"x86_64-linux"`                                                                                              - host os: `Linux 5.4.72-microsoft-standard-WSL2, NixOS, 20.09.20210412.cce26cd (Nightingale)`                          - multi-user?: `yes`                                                                                                    - sandbox: `yes`                                                                                                        - version: `nix-env (Nix) 2.4pre20210326_dd77f71`                                                                       - channels(root): `"nixos-20.09.3788.d170a7bc397"`                                                                      - nixpkgs: `/nix/store/9idbr38c6h9yfyx5r08gn0la8l6rk4si-source`

flake.lock:
```
{
  "nodes": {
    "comma": {
      "flake": false,
      "locked": {
        "lastModified": 1588170489,
        "narHash": "sha256-IT7zlcM1Oh4sWeCJ1m4NkteuajPxTnNo1tbitG0eqlg=",
        "owner": "Shopify",
        "repo": "comma",
        "rev": "4a62ec17e20ce0e738a8e5126b4298a73903b468",
        "type": "github"
      },
      "original": {
        "owner": "Shopify",
        "repo": "comma",
        "type": "github"
      }
    },
    "home": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1617824794,
        "narHash": "sha256-UGkvzx0nIXHhNq/KwJLjXvKAQRE2V33MuX+UirvqrkQ=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "2aa20ae969f2597c4df10a094440a66e9d7f8c86",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "ref": "release-20.09",
        "repo": "home-manager",
        "type": "github"
      }
    },
    "kwin-ll": {
      "locked": {
        "lastModified": 1616190304,
        "narHash": "sha256-RPAw8r59RCkaAzNCc+aCRkOohtOrlIOQmheNfQpxUB4=",
        "owner": "InternetUnexplorer",
        "repo": "kwin-lowlatency-overlay",
        "rev": "6488cc6dd279106ed835a8a5b8f7b2db1376f993",
        "type": "github"
      },
      "original": {
        "owner": "InternetUnexplorer",
        "repo": "kwin-lowlatency-overlay",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1618258464,
        "narHash": "sha256-pOnRc1lXouE8MTRB2M7TuQrcqWIPJV/iunc7FL4EIEo=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "cce26cd83d20356ee96ac9cf1de748e87fcc50b5",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-20.09",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-unstable": {
      "locked": {
        "lastModified": 1618251784,
        "narHash": "sha256-/IG7op2hUVnjzKt2UXL152+YsL0gdPakk6/RxondIJ0=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "311ceed827f531f88f46222920cd1ebb2c101f73",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "comma": "comma",
        "home": "home",
        "kwin-ll": "kwin-ll",
        "nixpkgs": "nixpkgs",
        "nixpkgs-unstable": "nixpkgs-unstable"
      }
    }
  },
  "root": "root",
  "version": 7
}

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119399
