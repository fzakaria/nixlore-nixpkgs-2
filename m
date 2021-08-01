From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] soapui: 5.5.0 -> 5.6.0
Date: Sun, 01 Aug 2021 04:20:50 +0000
Message-ID: <131307.c890447185@nixpkgs.nixlore.dev>
In-Reply-To: <131307@nixpkgs.nixlore.dev>
References: <131307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131307#issuecomment-890447185
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-131307]$ soapui                                                                                                                                
================================                                                                                                                                                     
=                                                                                                                                                                                    
= SOAPUI_HOME = /nix/store/x9kllr4f7vxnrsvqh5774vg7hfwk342s-soapui-5.6.0/share/java                                                                                                  
=                                                                                         
================================                                                          
Configuring log4j from [/nix/store/x9kllr4f7vxnrsvqh5774vg7hfwk342s-soapui-5.6.0/share/java/bin/soapui-log4j.xml]                                                                    
log4j:ERROR setFile(null,true) call failed.                                                                                                                                          
java.io.FileNotFoundException: global-groovy.log (Permission denied)                                                                                                                 
        at java.base/java.io.FileOutputStream.open0(Native Method)                                                                                                                   
        at java.base/java.io.FileOutputStream.open(FileOutputStream.java:298)             
        at java.base/java.io.FileOutputStream.<init>(FileOutputStream.java:237)           
        at java.base/java.io.FileOutputStream.<init>(FileOutputStream.java:158)           
        at org.apache.log4j.FileAppender.setFile(FileAppender.java:289)                                                                                                              
        at org.apache.log4j.FileAppender.activateOptions(FileAppender.java:163)                                                                                                      
        at org.apache.log4j.config.PropertySetter.activate(PropertySetter.java:256)                                                                                                  
        at org.apache.log4j.xml.DOMConfigurator.parseAppender(DOMConfigurator.java:220)                                                                                              
        at org.apache.log4j.xml.DOMConfigurator.findAppenderByName(DOMConfigurator.java:150)                                                                                         
        at org.apache.log4j.xml.DOMConfigurator.findAppenderByReference(DOMConfigurator.java:163)                                                                                    
        at org.apache.log4j.xml.DOMConfigurator.parseChildrenOfLoggerElement(DOMConfigurator.java:425)                                                                               
        at org.apache.log4j.xml.DOMConfigurator.parseCategory(DOMConfigurator.java:345)                                                                                              
        at org.apache.log4j.xml.DOMConfigurator.parse(DOMConfigurator.java:827)                                                                                                      
        at org.apache.log4j.xml.DOMConfigurator.doConfigure(DOMConfigurator.java:712)                                                                                                
        at org.apache.log4j.xml.DOMConfigurator.doConfigure(DOMConfigurator.java:604)                                                                                                
        at org.apache.log4j.xml.XMLWatchdog.doOnChange(DOMConfigurator.java:861)                                                                                                     
        at org.apache.log4j.helpers.FileWatchdog.checkAndConfigure(FileWatchdog.java:88)                                                                                             
        at org.apache.log4j.helpers.FileWatchdog.<init>(FileWatchdog.java:57)     
        at org.apache.log4j.xml.XMLWatchdog.<init>(DOMConfigurator.java:853)                                                                                                         
        at org.apache.log4j.xml.DOMConfigurator.configureAndWatch(DOMConfigurator.java:584)                                                                                          
        at com.eviware.soapui.DefaultSoapUICore.initLog(DefaultSoapUICore.java:493)                                                                                                  
        at com.eviware.soapui.DefaultSoapUICore.init(DefaultSoapUICore.java:136)                                                                                                     
        at com.eviware.soapui.StandaloneSoapUICore.<init>(StandaloneSoapUICore.java:38)                                                                                              
        at com.eviware.soapui.SoapUI$SoapUIRunner.run(SoapUI.java:791)                                                                                                               
        at java.desktop/java.awt.event.InvocationEvent.dispatch(InvocationEvent.java:313)                                                                                            
        at java.desktop/java.awt.EventQueue.dispatchEventImpl(EventQueue.java:770)                                                                                                   
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:721)                                                                                                               
        at java.desktop/java.awt.EventQueue$4.run(EventQueue.java:715)                                                                                                               
        at java.base/java.security.AccessController.doPrivileged(Native Method)        
        at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(ProtectionDomain.java:85)                                                         
        at java.desktop/java.awt.EventQueue.dispatchEvent(EventQueue.java:740)         
        at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(EventDispatchThread.java:203)                                                           
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(EventDispatchThread.java:124)                                                                               
        at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(EventDispatchThread.java:113)                                                                            
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:109)                                                                                        
        at java.desktop/java.awt.EventDispatchThread.pumpEvents(EventDispatchThread.java:101)                                                                                        
        at java.desktop/java.awt.EventDispatchThread.run(EventDispatchThread.java:90)  
```
