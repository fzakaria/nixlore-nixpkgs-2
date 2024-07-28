From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager-qt: NameError: name 'yubikey' is not defined
Date: Sun, 28 Jul 2024 12:23:02 +0000
Message-ID: <122575.c2254500302@nixpkgs.nixlore.dev>
In-Reply-To: <122575@nixpkgs.nixlore.dev>
References: <122575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122575#issuecomment-2254500302
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same (?) issue occurs in `nixos-unstable`.
I don't know since when it's broken, but it still works in `nixos-24.05`.

cc @avdv

log:
```
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"qrc:///py/yubikey.py\", line 53, in <module>\n    from ykman.otp import (\n\nImportError: cannot import name '_PrepareUploadFailed' from 'ykman.otp' (/nix/store/41c6wpqh91
s5qpykn8bsrnlcyfxg2r92-python3.12-yubikey-manager-5.5.1/lib/python3.12/site-packages/ykman/otp.py)\n"                                                                                                                                         
qml: Cannot import module: yubikey (Traceback (most recent call last):                                                                                                                                                                        
                                                                                                                                                                                                                                              
  File "qrc:///py/yubikey.py", line 53, in <module>                                                                                                                                                                                           
    from ykman.otp import (                                                                                                                                                                                                                   
                                                                                                                                                                                                                                              
ImportError: cannot import name '_PrepareUploadFailed' from 'ykman.otp' (/nix/store/41c6wpqh91s5qpykn8bsrnlcyfxg2r92-python3.12-yubikey-manager-5.5.1/lib/python3.12/site-packages/ykman/otp.py)                                              
)                                                                                                                                                                                                                                             
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'yubikey' is not defined\n"                                                                                             
qml: Function not found: 'yubikey.init' (Traceback (most recent call last):                                                                                                                                                                   
                                                                                                                                                                                                                                              
  File "<string>", line 1, in <module>                                                                                                                                                                                                        
                                                                                                                                                                                                                                              
NameError: name 'yubikey' is not defined                                                                                                                                                                                                      
)                                                                                                                                                                                                                                             
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'yubikey' is not defined\n"                                                                                             
qml: Function not found: 'yubikey.controller.refresh' (Traceback (most recent call last):                                                                                                                                                     
                                                                                                                                                                                                                                              
  File "<string>", line 1, in <module>                                                                                                                                                                                                        
                                                                                                                                                                                                                                              
NameError: name 'yubikey' is not defined                                                                                                                                                                                                      
)                                                                                                                                                                                                                                             
qml: qrc:/qml/YubiKey.qml:208: TypeError: Cannot read property 'success' of undefined                                                                                                                                                         
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError: name 'yubikey' is not defined\n"                                                                                             
qml: Function not found: 'yubikey.controller.refresh' (Traceback (most recent call last):                                                                                                                                                     
                                                                                                                                                                                                                                              
  File "<string>", line 1, in <module>                                                                                                                                                                                                        
                                                                                                                                                                                                                                              
NameError: name 'yubikey' is not defined                                                                                                                                                                                                      
)
```
