From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 82.0.3 -> 83.0
Date: Tue, 17 Nov 2020 14:38:58 +0000
Message-ID: <104051.c728971025@nixpkgs.nixlore.dev>
In-Reply-To: <104051@nixpkgs.nixlore.dev>
References: <104051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104051#issuecomment-728971025
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox-pipewire-0-3.patch` fails to apply
```
building '/nix/store/jkvbnhp5y4njp8ybz65h5kh2rvbk5c5k-firefox-unwrapped-83.0.drv'...
unpacking sources                                               
unpacking source archive /nix/store/xaik8r747zfc7vjrl50bnmyrvriib0km-firefox-83.0.source.tar.xz
source root is firefox-83.0                                                                                                     
setting SOURCE_DATE_EPOCH to timestamp 1605204503 of file firefox-83.0/sourcestamp.txt                                          
patching sources                                                                                                                                                                                                     
applying patch /nix/store/z0ib43s19d95ljf77cz7dmg86zi86f95-env_var_for_system_dir.patch                                                                                                                              
patching file toolkit/xre/nsXREDirProvider.cpp                                                                                                                  
Hunk #1 succeeded at 306 (offset 4 lines).                                                                                                                      
applying patch /nix/store/4ixnlcwmykmip9v3s6j5qkk0k18r9sj9-firefox-pipewire-0-3.patch                                           
patching file config/system-headers.mozbuild                    
can't find file to patch at input line 21                       
Perhaps you used the wrong -p or --strip option?                
The text leading up to this was:                                
--------------------------                                                                                                      
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/BUILD.gn                                                               
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/BUILD.gn                                                                                                                                                    
--------------------------                                                                                                                                                                                           
File to patch:                                                                                                                                                  
Skip this patch? [y]                                                                                                                                            
Skipping patch.                                                 
1 out of 1 hunk ignored                                         
can't find file to patch at input line 32                       
Perhaps you used the wrong -p or --strip option?                
The text leading up to this was:                                
--------------------------                                                                                                      
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/desktop_capture_generic_gn/moz.build                                   
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/desktop_capture_generic_gn/moz.build                                                                                                                        
--------------------------                                                                                                                                                                                           
File to patch:                                                                                                                                                  
Skip this patch? [y]                                                                                                                                            
Skipping patch.                                                 
1 out of 1 hunk ignored                                         
can't find file to patch at input line 65                       
Perhaps you used the wrong -p or --strip option?                
The text leading up to this was:                                
--------------------------                                                                                                      
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/desktop_capture_options.h                                              
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/desktop_capture_options.h                                                                                                                                   
--------------------------                                                                                                                                                                                           
File to patch:                                                                                                                                                  
Skip this patch? [y]                                                                                                                                            
Skipping patch.                                                 
1 out of 1 hunk ignored                                                                                                         
can't find file to patch at input line 76                                                                                       
Perhaps you used the wrong -p or --strip option?                                                                                
The text leading up to this was:                                
--------------------------                                                      
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/base_capturer_pipewire.cc                                        
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/base_capturer_pipewire.cc                                                                                                                             
--------------------------                                                                                                                                                                                           
File to patch:                                                                                                                                                  
Skip this patch? [y]                                                                                                                                            
Skipping patch.                                                                 
11 out of 11 hunks ignored                                                      
can't find file to patch at input line 672                                      
Perhaps you used the wrong -p or --strip option?                                
The text leading up to this was:                                                
--------------------------                                                                                                                                      
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/base_capturer_pipewire.h                                                                         
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/base_capturer_pipewire.h                                                                         
--------------------------                                                                                                                                                                                           
File to patch:                                                                                            
Skip this patch? [y]                                                                                      
Skipping patch.                                                                                           
3 out of 3 hunks ignored                                                                                  
can't find file to patch at input line 785                                                                
Perhaps you used the wrong -p or --strip option?                                                          
The text leading up to this was:                                                                          
--------------------------                                                                                
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/screen_capturer_pipewire.cc                                      
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/screen_capturer_pipewire.cc                                                                                                                           
--------------------------                                                                                                                                                                                           
File to patch:                                                                                            
Skip this patch? [y]                                                                                      
Skipping patch.                                                                                           
1 out of 1 hunk ignored                                                                                   
can't find file to patch at input line 796                                                                
Perhaps you used the wrong -p or --strip option?                                                                                                                                                                     
The text leading up to this was:                                                                                                                                                                                     
--------------------------                                                                                                                                                                                           
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/window_capturer_pipewire.cc                                      
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/linux/window_capturer_pipewire.cc                                      
--------------------------                                                                                                      
File to patch:                                                                                                                  
Skip this patch? [y]                                                                                                            
Skipping patch.                                                                                                                 
1 out of 1 hunk ignored                                                                                                         
can't find file to patch at input line 807                                                                                      
Perhaps you used the wrong -p or --strip option?                                                                                
The text leading up to this was:                                                                                                
--------------------------                                                                                                      
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/screen_capturer_linux.cc                                               
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/screen_capturer_linux.cc                                               
--------------------------                                                                                                      
File to patch:                                                                                                                  
Skip this patch? [y]                                                                                                            
Skipping patch.                                                                                                                 
1 out of 1 hunk ignored                                                                                                         
can't find file to patch at input line 818                                                                                      
Perhaps you used the wrong -p or --strip option?                                                                                
The text leading up to this was:                                                                                                
--------------------------                                                                                                      
|--- a/media/webrtc/trunk/webrtc/modules/desktop_capture/window_capturer_linux.cc                                               
|+++ b/media/webrtc/trunk/webrtc/modules/desktop_capture/window_capturer_linux.cc                                               
--------------------------                                                                                                      
File to patch:                                                                                                                  
Skip this patch? [y]                                                                                                            
Skipping patch.                                                                                                                 
1 out of 1 hunk ignored                                                                                                         
builder for '/nix/store/jkvbnhp5y4njp8ybz65h5kh2rvbk5c5k-firefox-unwrapped-83.0.drv' failed with exit code 1                    
cannot build derivation '/nix/store/vq9r9kbi315c393fjxgsdjwrd2xx8h8w-firefox-83.0.drv': 1 dependencies couldn't be built        
error: build of '/nix/store/vq9r9kbi315c393fjxgsdjwrd2xx8h8w-firefox-83.0.drv' failed                                           
```
