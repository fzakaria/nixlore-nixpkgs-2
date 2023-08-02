From: "Ducky6944" <Ducky6944@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SKHD no longer in PATH
Date: Wed, 02 Aug 2023 08:57:15 +0000
Message-ID: <246740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246740
X-GitHub-Login: Ducky6944
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Possibly coincidence, but it seems skhd is no longer in my user $PATH after the most recent update. It's in the store and works as a service, but I can no longer use it in the terminal without referencing the store's path. There doesn't seem to be any recent changes in the nix-darwin service setup and every other nix package I have installed appears in the path. 

### Steps To Reproduce
Steps to reproduce the behavior:
Disable the service, update/re-enable at 0.3.9.

### Expected behavior
I expect it the binary to be somewhere in the User's $PATH.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 19 paths will be fetched (77.09 MiB download, 477.98 MiB unpacked):                                                                                                                                                                                     
  /nix/store/63l88h4b6jqasxrm10q38xysg1pd96g2-binutils-2.40                                                                                                                                                                                                   
  /nix/store/2m21s2if3ps50bljs9z6swnfp4fd185y-binutils-2.40-lib                                                                                                                                                                                               
  /nix/store/0i2sn40fp7mncwzah2mryjkdy3wx4z8r-cctools-binutils-darwin-11.1.0-973.0.1                                                                                                                                                                          
  /nix/store/qridnykybxbk74v5akvbpmyz66rhkxzk-cctools-binutils-darwin-wrapper-11.1.0-973.0.1                                                                                                                                                                  
  /nix/store/4wxqh6xgajf11iqm5gs4xdcmlrhszh85-cctools-llvm-11.1.0-973.0.1                                                                                                                                                                                     
  /nix/store/9hvs197fagwy7087imf8c6d2709prkc8-cctools-port-973.0.1                                                                                                                                                                                            
  /nix/store/gcbmg7a0fhdcda42g7qp7ngqcix7bax5-clang-11.1.0                                                                                                                                                                                                    
  /nix/store/48arc97ghg19wmyzwzh9s01yj1l27ala-clang-11.1.0-lib                                                                                                                                                                                                
  /nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0                                                                                                                                                                                            
  /nix/store/a0zp0y92xf911x27jf9ahd67265d2jds-expand-response-params                                                                                                                                                                                          
  /nix/store/8gmplykr8jq1jia5pilksb9sdhf43q9a-libtapi-1100.0.11                                                                                                                                                                                               
  /nix/store/2k4rx7x1h8s1g1rk89d9v0qbvwa6g8x5-lld-11.1.0                                                                                                                                                                                                      
  /nix/store/rilmzxxwi9shbwvynmg3vq9n3l612cwf-llvm-11.1.0                                                                                                                                                                                                     
  /nix/store/zab4ppvh01x25dxibjz5zhm67cmyfgqx-llvm-11.1.0-lib                                                                                                                                                                                                 
  /nix/store/4cinjpx3n8kp8b1ak4irbp4s82vkl3ns-llvm-binutils-11.1.0                                                                                                                                                                                            
  /nix/store/kk8h42krx1fxlahavdcxnaqci8z93q8f-post-link-sign-hook                                                                                                                                                                                             
  /nix/store/8dgj20jwpg9rsxib9nmw1yji6zwjd4dw-signing-utils                                                                                                                                                                                                   
  /nix/store/f4jv8pbngv2gmq7dif39pygrwgmx99zr-sigtool-0.1.3                                                                                                                                                                                                   
  /nix/store/lplcqh67ldaj5f4pg4js2sgf860nn4iz-stdenv-darwin                                                                                                                                                                                                   
copying path '/nix/store/a0zp0y92xf911x27jf9ahd67265d2jds-expand-response-params' from 'https://cache.nixos.org'...                                                                                                                                           
copying path '/nix/store/zab4ppvh01x25dxibjz5zhm67cmyfgqx-llvm-11.1.0-lib' from 'https://cache.nixos.org'...                                                                                                                                                  
copying path '/nix/store/f4jv8pbngv2gmq7dif39pygrwgmx99zr-sigtool-0.1.3' from 'https://cache.nixos.org'...                                                                                                                                                    
copying path '/nix/store/2m21s2if3ps50bljs9z6swnfp4fd185y-binutils-2.40-lib' from 'https://cache.nixos.org'...                                                                                                                                                
copying path '/nix/store/8gmplykr8jq1jia5pilksb9sdhf43q9a-libtapi-1100.0.11' from 'https://cache.nixos.org'...                                                                                                                                                
copying path '/nix/store/kk8h42krx1fxlahavdcxnaqci8z93q8f-post-link-sign-hook' from 'https://cache.nixos.org'...                                                                                                                                              
copying path '/nix/store/63l88h4b6jqasxrm10q38xysg1pd96g2-binutils-2.40' from 'https://cache.nixos.org'...                                                                                                                                                    
copying path '/nix/store/9hvs197fagwy7087imf8c6d2709prkc8-cctools-port-973.0.1' from 'https://cache.nixos.org'...                                                                                                                                             
copying path '/nix/store/48arc97ghg19wmyzwzh9s01yj1l27ala-clang-11.1.0-lib' from 'https://cache.nixos.org'...                                                                                                                                                 
copying path '/nix/store/2k4rx7x1h8s1g1rk89d9v0qbvwa6g8x5-lld-11.1.0' from 'https://cache.nixos.org'...                                                                                                                                                       
copying path '/nix/store/rilmzxxwi9shbwvynmg3vq9n3l612cwf-llvm-11.1.0' from 'https://cache.nixos.org'...                                                                                                                                                      
copying path '/nix/store/4cinjpx3n8kp8b1ak4irbp4s82vkl3ns-llvm-binutils-11.1.0' from 'https://cache.nixos.org'...                                                                                                                                             
copying path '/nix/store/gcbmg7a0fhdcda42g7qp7ngqcix7bax5-clang-11.1.0' from 'https://cache.nixos.org'...                                                                                                                                                     
copying path '/nix/store/4wxqh6xgajf11iqm5gs4xdcmlrhszh85-cctools-llvm-11.1.0-973.0.1' from 'https://cache.nixos.org'...                                                                                                                                      
copying path '/nix/store/0i2sn40fp7mncwzah2mryjkdy3wx4z8r-cctools-binutils-darwin-11.1.0-973.0.1' from 'https://cache.nixos.org'...                                                                                                                           
copying path '/nix/store/8dgj20jwpg9rsxib9nmw1yji6zwjd4dw-signing-utils' from 'https://cache.nixos.org'...                                                                                                                                                    
copying path '/nix/store/qridnykybxbk74v5akvbpmyz66rhkxzk-cctools-binutils-darwin-wrapper-11.1.0-973.0.1' from 'https://cache.nixos.org'...                                                                                                                   
copying path '/nix/store/y432q34aj5h9qn5qzm4w066j5l5dhmd2-clang-wrapper-11.1.0' from 'https://cache.nixos.org'...                                                                                                                                             
copying path '/nix/store/lplcqh67ldaj5f4pg4js2sgf860nn4iz-stdenv-darwin' from 'https://cache.nixos.org'...                                                                                                                                                    
 - system: `"aarch64-darwin"`                                                                                                                                                                                                                                 
 - host os: `Darwin 23.0.0, macOS 14.0`                                                                                                                                                                                                                       
 - multi-user?: `yes`                                                                                                                                                                                                                                         
 - sandbox: `no`                                                                                                                                                                                                                                              
 - version: `nix-env (Nix) 2.15.1`                                                                                                                                                                                                                            
 - channels(root): `"nixpkgs"`                                                                                                                                                                                                                                
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`    
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246740
